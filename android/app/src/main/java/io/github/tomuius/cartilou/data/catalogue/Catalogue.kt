package io.github.tomuius.cartilou.data.catalogue

import androidx.annotation.DrawableRes
import io.github.tomuius.cartilou.data.tcgdex.Card
import io.github.tomuius.cartilou.data.tcgdex.CardSet
import io.github.tomuius.cartilou.data.tcgdex.CardSetBrief
import io.github.tomuius.cartilou.data.tcgdex.Lang
import io.github.tomuius.cartilou.data.tcgdex.Tcgdex
import kotlinx.coroutines.async
import kotlinx.coroutines.awaitAll
import kotlinx.coroutines.coroutineScope
import kotlinx.coroutines.sync.Mutex
import kotlinx.coroutines.sync.withLock

/**
 * Un bloc prêt à afficher : une ligne de la liste des séries (Catalogue, Ma
 * collection, choix de l'extension à scanner).
 *
 * [logoUrl] : logo de la série chez TCGdex ; [logoRes] : image de l'appli
 * (Wizards) ; sans l'un ni l'autre, une pastille avec [badge] ou les initiales.
 * [sets] : ses extensions, les plus récentes en haut.
 *
 * « data class » : Kotlin fournit copy(), qui sert à garder seulement
 * certaines extensions (recherche dans le choix de l'extension à scanner).
 */
data class Block(
    val id: String,
    val name: String,
    val logoUrl: String?,
    @param:DrawableRes val logoRes: Int?,
    val badge: String?,
    val sets: List<CardSetBrief>,
)

/** Pour chaque extension, l'identifiant de son bloc (pour ranger Ma collection). */
fun blockIdBySet(blocks: List<Block>): Map<String, String> =
    blocks.flatMap { block -> block.sets.map { set -> set.id to block.id } }.toMap()

/**
 * Le catalogue tel que Cartilou le range (voir Classement.kt) : les blocs, et
 * les extensions et cartes lues chez TCGdex dans la bonne langue.
 */
object Catalogue {

    private val lock = Mutex()

    /** Les blocs, gardés en mémoire tant que l'appli est ouverte (null avant le premier chargement réussi). */
    private var cachedBlocks: List<Block>? = null

    /**
     * Tous les blocs, dans l'ordre d'affichage, sans les blocs vides.
     *
     * Le premier appel lit chez TCGdex la liste des séries, chaque série (une
     * requête par série, lancées en même temps) et la liste des extensions
     * anglaises ; tout passe par le cache de 7 jours. Ensuite, les blocs sont
     * gardés en mémoire. Un échec n'est pas gardé : l'appel suivant réessaie.
     */
    suspend fun blocks(): List<Block> = lock.withLock {
        cachedBlocks ?: load().also { cachedBlocks = it }
    }

    /** Un bloc d'après son identifiant. */
    suspend fun block(id: String): Block =
        blocks().firstOrNull { it.id == id } ?: throw NoSuchElementException("Série introuvable : $id")

    /** Une extension et ses cartes, dans sa langue (voir Classement.kt). */
    suspend fun set(setId: String): CardSet = Tcgdex.set(setId, langOfSet(setId))

    /**
     * La fiche d'une carte, dans la langue de son extension [setId].
     * On demande l'extension plutôt que de la déduire de l'identifiant de la
     * carte : « 2018sm-1 » (édition américaine) et « 2018sm-fr-1 » (édition
     * française) commencent tous deux par « 2018sm- ».
     */
    suspend fun card(cardId: String, setId: String): Card = Tcgdex.card(cardId, langOfSet(setId))

    /**
     * Toutes les extensions en bref, pour leur nom et leur total imprimé : les
     * françaises, et les anglaises du classement.
     */
    suspend fun allSetBriefs(): List<CardSetBrief> = Tcgdex.allSets(Lang.FR) + englishSetBriefs()

    /** Les extensions du classement que TCGdex n'a qu'en anglais. */
    private suspend fun englishSetBriefs(): List<CardSetBrief> =
        Tcgdex.allSets(Lang.EN).filter { isEnglishSet(it.id) }

    /** Construit les blocs (règles décrites en tête de Classement.kt). */
    private suspend fun load(): List<Block> = coroutineScope {
        val series = Tcgdex.series(Lang.FR).filter { it.id !in HIDDEN_SERIES }
        // Les extensions de chaque série, de la plus ancienne à la plus récente
        // (ordre de TCGdex, constaté en test le 26/11/2026).
        val setsBySerie: Map<String, List<CardSetBrief>> = series
            .map { serie -> async { serie.id to Tcgdex.serie(serie.id, Lang.FR).sets } }
            .awaitAll()
            .toMap()
        val englishById = englishSetBriefs().associateBy { it.id }
        val frenchById = setsBySerie.values.flatten().associateBy { it.id }

        // Extensions rangées par PLACEMENTS : retirées de leur série TCGdex.
        val placed = PLACEMENTS.map { it.setId }.toSet()
        // Séries reprises par un bloc du bas : elles ne forment pas leur propre bloc.
        val absorbed = BOTTOM_BLOCKS.flatMap { it.series }.toSet()
        val ownSeries = series.filter { it.id !in absorbed }

        fun setsOf(serieIds: List<String>): MutableList<CardSetBrief> =
            serieIds.flatMap { setsBySerie[it].orEmpty() }.filter { it.id !in placed }.toMutableList()

        // Extensions de chaque bloc, de la plus ancienne à la plus récente.
        val chronological = mutableMapOf<String, MutableList<CardSetBrief>>()
        ownSeries.forEach { chronological[it.id] = setsOf(listOf(it.id)) }
        BOTTOM_BLOCKS.forEach { chronological[it.id] = setsOf(it.series) }

        for (placement in PLACEMENTS) {
            // Bloc absent (série disparue de TCGdex) ou extension introuvable : rangement ignoré.
            val list = chronological[placement.block] ?: continue
            val brief = (if (placement.lang == Lang.EN) englishById else frenchById)[placement.setId] ?: continue
            val index = when (val after = placement.after) {
                null -> 0
                else -> list.indexOfFirst { it.id == after }.let { found -> if (found < 0) list.size else found + 1 }
            }
            list.add(index, brief)
        }

        // Séries TCGdex d'abord, les plus récentes en haut ; puis les blocs du bas.
        val tcgdexBlocks = ownSeries.asReversed().map { serie ->
            Block(serie.id, serie.name, serie.logo, null, null, chronological.getValue(serie.id).reversed())
        }
        val bottomBlocks = BOTTOM_BLOCKS.map { bottom ->
            Block(bottom.id, bottom.name, null, bottom.logo, bottom.badge, chronological.getValue(bottom.id).reversed())
        }
        (tcgdexBlocks + bottomBlocks).filter { it.sets.isNotEmpty() }
    }
}
