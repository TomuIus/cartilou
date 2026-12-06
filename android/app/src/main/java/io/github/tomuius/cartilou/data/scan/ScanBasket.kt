package io.github.tomuius.cartilou.data.scan

import android.util.Log
import io.github.tomuius.cartilou.data.supabase.CardVersion
import io.github.tomuius.cartilou.data.tcgdex.CardBrief
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.flow.update
import kotlinx.coroutines.launch
import kotlinx.coroutines.sync.Mutex
import kotlinx.coroutines.sync.withLock
import kotlinx.serialization.Serializable
import kotlinx.serialization.decodeFromString
import kotlinx.serialization.encodeToString
import kotlinx.serialization.json.Json
import java.io.File

/**
 * Une ligne du panier : une carte, une version, un nombre d'exemplaires.
 * [version] : valeur de la colonne « version » (« normale », « reverse »…),
 * ou null pour « Proposée » (la version proposée de la carte, déterminée à
 * l'enregistrement dans la collection).
 */
@Serializable
data class BasketItem(
    val cardId: String,
    val name: String,
    val localId: String,
    val image: String? = null,
    val version: String? = null,
    val quantity: Int = 1,
) {
    /** Deux lignes sont fusionnées si la carte et la version sont les mêmes. */
    val key: String get() = "$cardId|${version.orEmpty()}"

    val cardVersion: CardVersion? get() = version?.let { CardVersion.fromDb(it) }
}

/**
 * Le panier du scan (décision du 27/11/2026, option C) : les cartes
 * reconnues s'y accumulent sans être enregistrées ; on vérifie, puis on
 * ajoute tout à la collection d'un coup.
 *
 * Gardé dans un petit fichier JSON sur le téléphone (dossier privé de
 * l'appli) et réécrit à chaque changement : le panier survit à la fermeture
 * de l'appli. Préparé au démarrage par [init] (dans CartilouApplication).
 */
object ScanBasket {

    private val json = Json { ignoreUnknownKeys = true }
    private val io = CoroutineScope(SupervisorJob() + Dispatchers.IO)
    private val fileLock = Mutex()
    private lateinit var file: File

    private val _items = MutableStateFlow<List<BasketItem>>(emptyList())
    val items: StateFlow<List<BasketItem>> = _items.asStateFlow()

    /** À appeler une fois au démarrage, avec le dossier privé de l'appli (filesDir). */
    fun init(filesDir: File) {
        file = File(filesDir, "panier_scan.json")
        io.launch {
            val saved = runCatching { json.decodeFromString<List<BasketItem>>(file.readText()) }.getOrNull()
            if (saved != null) _items.value = saved
        }
    }

    /**
     * Ajoute un exemplaire : nouvelle ligne en haut, ou ligne existante + 1,
     * remontée en haut (décision du 01/12/2026). La première ligne est donc
     * toujours la dernière carte scannée ; l'écran du scan fait défiler la
     * liste jusqu'à elle.
     */
    fun add(card: CardBrief, version: CardVersion?) {
        val item = BasketItem(card.id, card.name, card.localId, card.image, version?.dbValue)
        change { list ->
            val existing = list.firstOrNull { it.key == item.key }
            if (existing != null) {
                listOf(existing.copy(quantity = existing.quantity + 1)) + list.filterNot { it.key == item.key }
            } else {
                listOf(item) + list
            }
        }
    }

    /** Change le nombre d'exemplaires d'une ligne ; à 0, la ligne disparaît. */
    fun setQuantity(item: BasketItem, quantity: Int) = change { list ->
        if (quantity <= 0) list.filterNot { it.key == item.key }
        else list.map { if (it.key == item.key) it.copy(quantity = quantity) else it }
    }

    /**
     * Change la version d'une ligne. Sur une ligne de plusieurs exemplaires,
     * un seul exemplaire change (décision du 06/12/2026) : par exemple une
     * normale et une reverse de la même carte, scannées à la suite, d'abord
     * rangées ensemble (« × 2 »). Cet exemplaire rejoint la ligne de la
     * nouvelle version s'il y en a une, sinon une nouvelle ligne juste sous la
     * ligne d'origine. Une ligne d'un seul exemplaire change entièrement (et
     * rejoint elle aussi une ligne identique s'il y en a une).
     */
    fun setVersion(item: BasketItem, version: CardVersion?) = change { list ->
        // La ligne telle qu'elle est maintenant (son nombre a pu changer).
        val current = list.firstOrNull { it.key == item.key } ?: return@change list
        val moved = current.copy(version = version?.dbValue, quantity = 1)
        if (moved.key == current.key) return@change list // même version : rien à faire
        val twin = list.firstOrNull { it.key == moved.key }
        // L'exemplaire qui change quitte sa ligne (qui disparaît s'il était seul).
        val left = if (current.quantity > 1) {
            list.map { if (it.key == current.key) it.copy(quantity = it.quantity - 1) else it }
        } else {
            list.filterNot { it.key == current.key }
        }
        when {
            twin != null -> left.map { if (it.key == twin.key) it.copy(quantity = it.quantity + 1) else it }
            current.quantity > 1 -> left.flatMap { if (it.key == current.key) listOf(it, moved) else listOf(it) }
            else -> list.map { if (it.key == current.key) moved else it } // même place dans la liste
        }
    }

    fun remove(item: BasketItem) = change { list -> list.filterNot { it.key == item.key } }

    fun clear() = change { emptyList() }

    private fun change(transform: (List<BasketItem>) -> List<BasketItem>) {
        _items.update(transform)
        save()
    }

    /** Réécrit le fichier (fichier temporaire puis renommage : jamais de fichier à moitié écrit). */
    private fun save() {
        val snapshot = _items.value
        io.launch {
            fileLock.withLock {
                runCatching {
                    val tmp = File(file.parentFile, file.name + ".tmp")
                    tmp.writeText(json.encodeToString(snapshot))
                    if (!tmp.renameTo(file)) {
                        file.delete()
                        tmp.renameTo(file)
                    }
                }.onFailure { Log.w("Cartilou", "Panier non enregistré : $it") }
            }
        }
    }
}
