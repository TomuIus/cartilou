package io.github.tomuius.cartilou.data.tcgdex

import io.github.tomuius.cartilou.data.catalogue.Pokepedia
import io.ktor.client.HttpClient
import io.ktor.client.engine.android.Android
import io.ktor.client.request.get
import io.ktor.client.statement.bodyAsText
import io.ktor.http.appendPathSegments
import kotlinx.serialization.SerializationException
import kotlinx.serialization.decodeFromString
import kotlinx.serialization.json.Json
import java.io.File

/**
 * Langue des données TCGdex. Elle fait partie de l'adresse (« …/v2/fr/… ») et
 * du nom des fichiers du cache. Le français partout, sauf pour les extensions
 * que TCGdex n'a qu'en anglais (liste dans data/catalogue/Classement.kt,
 * décisions du 29/11/2026).
 */
enum class Lang(val code: String) {
    FR("fr"),
    EN("en"),
}

/**
 * Le client TCGdex : toutes les requêtes vers l'API passent par ici.
 *
 * « object » : il n'en existe qu'un seul exemplaire dans toute l'appli. Il doit
 * être préparé une fois au démarrage avec [init] (fait dans CartilouApplication).
 *
 * Les fonctions sont « suspend » : elles attendent la réponse du réseau sans
 * bloquer l'écran (c'est le principe des coroutines). On les appelle depuis
 * un ViewModel.
 *
 * Chaque réponse passe par le cache (TcgdexCache.kt) : une donnée déjà
 * chargée depuis moins de 7 jours n'est pas redemandée.
 */
object Tcgdex {

    /** Adresse de l'API, sans la langue (ajoutée à chaque requête). */
    private const val API = "https://api.tcgdex.net/v2"

    private val client = HttpClient(Android) {
        // Une réponse d'erreur (404, 500…) déclenche une exception, que
        // l'écran affiche comme une erreur.
        expectSuccess = true
    }

    /**
     * Lecture du JSON. On reçoit d'abord le texte brut (pour pouvoir
     * l'enregistrer tel quel dans le cache), puis on le transforme en objets
     * Kotlin ici.
     */
    private val json = Json {
        // Ignore les champs qu'on n'a pas déclarés dans TcgdexModels.kt.
        ignoreUnknownKeys = true
        // D'après la documentation, le numéro d'une carte (localId) peut
        // être un texte ou un nombre : on accepte les deux.
        isLenient = true
    }

    private lateinit var cache: TcgdexCache

    /** À appeler une fois au démarrage de l'appli, avec le dossier cache d'Android. */
    fun init(cacheDir: File) {
        cache = TcgdexCache(File(cacheDir, "tcgdex"))
    }

    // La langue est toujours indiquée pour une extension et une carte (pas de
    // valeur par défaut) : elle dépend de l'extension, et un oubli doit se
    // voir à la compilation. Voir Catalogue.set et Catalogue.card, qui la
    // choisissent d'après le classement.

    /** Toutes les séries (GET /v2/fr/series). */
    suspend fun series(lang: Lang = Lang.FR): List<SerieBrief> = getCached(lang, "series")

    /** Une série et ses extensions (GET /v2/fr/series/{id}). */
    suspend fun serie(id: String, lang: Lang = Lang.FR): Serie = getCached(lang, "series", id)

    /** Une extension et ses cartes (GET /v2/{langue}/sets/{id}). */
    suspend fun set(id: String, lang: Lang): CardSet = getCached(lang, "sets", id)

    /** Une carte complète (GET /v2/{langue}/cards/{id}, par exemple swsh3-136). */
    suspend fun card(id: String, lang: Lang): Card = getCached(lang, "cards", id)

    /**
     * Toutes les cartes, en bref : identifiant, numéro, nom, image
     * (GET /v2/fr/cards). Sert au scan, qui retrouve une carte d'après son
     * nom et son numéro sans rien demander au réseau à chaque image.
     * D'après la documentation de TCGdex, la pagination est désactivée par
     * défaut : on reçoit toute la liste d'un coup (taille non vérifiée,
     * probablement quelques Mo ; gardée 7 jours dans le cache comme le reste).
     */
    suspend fun allCards(lang: Lang = Lang.FR): List<CardBrief> = getCached(lang, "cards")

    /**
     * Toutes les extensions, en bref, avec leur nombre de cartes (GET
     * /v2/{langue}/sets). Constaté le 29/11/2026 : ni date de sortie ni série
     * dans cette liste.
     */
    suspend fun allSets(lang: Lang = Lang.FR): List<CardSetBrief> = getCached(lang, "sets")

    /**
     * Demande une adresse (par exemple « sets », « swsh3 ») dans la langue
     * [lang], en passant par le cache, puis transforme le JSON en objet du
     * type attendu (T).
     *
     * « inline » + « reified » : Kotlin garde le type T connu à l'exécution,
     * ce qui permet à la lecture du JSON de savoir quel objet construire.
     */
    private suspend inline fun <reified T> getCached(lang: Lang, vararg path: String): T {
        // Clé du cache, par exemple « fr_sets_swsh3 » ou « en_sets_gym1 ».
        val key = (listOf(lang.code) + path).joinToString("_")
        val text = cache.getOrFetch(key) { fetchText(lang, *path) }
        return try {
            json.decodeFromString<T>(text)
        } catch (e: SerializationException) {
            // Copie illisible (abîmée, ou d'une forme ancienne) : on l'efface et
            // on redemande une seule fois à TCGdex.
            cache.remove(key)
            json.decodeFromString<T>(cache.getOrFetch(key) { fetchText(lang, *path) })
        }
    }

    /** La requête elle-même : renvoie le texte JSON brut. */
    private suspend fun fetchText(lang: Lang, vararg path: String): String =
        client.get(API) { url { appendPathSegments(lang.code, *path) } }.bodyAsText()
}

// Adresses des images. TCGdex donne une adresse de base, à compléter :
// - cartes : « /low.webp » (245 × 337) ou « /high.webp » (600 × 825) ;
// - logos et symboles : « .webp ».
// Le format webp est le plus compact ; le png existe aussi.
// (Les images ne passent pas par ce cache : Coil a le sien.)
//
// Chaque fonction renvoie la liste des adresses à essayer dans l'ordre (voir
// ui/common/FallbackImage.kt). Liste vide = TCGdex ne donne pas d'image.

/**
 * Image d'une carte, en petite (« low ») ou grande (« high ») qualité :
 * en webp, puis en png. Depuis le 06/12/2026, une carte française sans image
 * chez TCGdex prend le scan de Poképédia, sinon l'image anglaise de TCGdex
 * (voir Catalogue.withImages) : pour un scan de Poképédia, sa vignette, puis
 * l'original (voir data/catalogue/Pokepedia.kt).
 */
fun cardImageUrls(image: String?, quality: String = "low"): List<String> = when {
    image == null -> emptyList()
    Pokepedia.isPokepediaImage(image) -> Pokepedia.imageUrls(image, quality)
    // Image du catalogue maison (stockage Supabase) : une adresse complète, une seule qualité.
    !image.startsWith(TCGDEX_ASSETS) -> listOf(image)
    else -> listOf("$image/$quality.webp", "$image/$quality.png")
}

/** Le début des adresses d'images de TCGdex ; les autres viennent du catalogue maison. */
private const val TCGDEX_ASSETS = "https://assets.tcgdex.net/"

/**
 * Logo ou symbole d'une série ou d'une extension : en français (webp, puis
 * png), puis en anglais en dernier recours (un logo reste reconnaissable).
 * Les symboles sont communs à toutes les langues (« /univ/ » dans l'adresse) :
 * dans ce cas, pas de version anglaise à essayer.
 */
fun assetUrls(asset: String?): List<String> {
    if (asset == null) return emptyList()
    // Logo du catalogue maison (stockage Supabase) : une adresse complète.
    if (!asset.startsWith(TCGDEX_ASSETS)) return listOf(asset)
    val english = asset.replace("/fr/", "/en/")
    return buildList {
        add("$asset.webp")
        add("$asset.png")
        if (english != asset) add("$english.webp")
    }
}
