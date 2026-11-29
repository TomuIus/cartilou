package io.github.tomuius.cartilou.data.catalogue

import androidx.annotation.DrawableRes
import io.github.tomuius.cartilou.data.tcgdex.Card
import io.github.tomuius.cartilou.data.tcgdex.CardSet
import io.github.tomuius.cartilou.data.tcgdex.CardSetBrief
import io.github.tomuius.cartilou.data.tcgdex.Lang
import io.github.tomuius.cartilou.data.tcgdex.SerieBrief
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
 * les extensions et cartes lues chez TCGdex dans la bonne langue, ou dans le
 * catalogue maison (voir Maison.kt).
 */
object Catalogue {

    /**
     * Le rangement des extensions TCGdex, avant l'ajout des extensions maison :
     * [ownSeries] : les séries TCGdex qui forment leur propre bloc, de la plus
     * ancienne à la plus récente ; [chronological] : les extensions de chaque
     * bloc (séries TCGdex et blocs du bas), de la plus ancienne à la plus récente.
     */
    private class Layout(
        val ownSeries: List<SerieBrief>,
        val chronological: Map<String, List<CardSetBrief>>,
    )

    private val lock = Mutex()

    /** Le rangement TCGdex, gardé en mémoire tant que l'appli est ouverte (null avant le premier chargement réussi). */
    private var cachedLayout: Layout? = null

    /**
     * Tous les blocs, dans l'ordre d'affichage, sans les blocs vides.
     *
     * Le premier appel lit chez TCGdex la liste des séries, chaque série (une
     * requête par série, lancées en même temps) et la liste des extensions
     * anglaises ; tout passe par le cache de 7 jours. Ce rangement est ensuite
     * gardé en mémoire ; un échec n'est pas gardé (l'appel suivant réessaie).
     * Les extensions maison, elles, sont relues à chaque appel et rangées
     * dans leur bloc.
     */
    suspend fun blocks(): List<Block> {
        val layout = lock.withLock { cachedLayout ?: loadLayout().also { cachedLayout = it } }
        return assemble(layout, Maison.extensions())
    }

    /** Un bloc d'après son identifiant. */
    suspend fun block(id: String): Block =
        blocks().firstOrNull { it.id == id } ?: throw NoSuchElementException("Série introuvable : $id")

    /** Une extension et ses cartes : du catalogue maison, ou de TCGdex dans sa langue (voir Classement.kt). */
    suspend fun set(setId: String): CardSet =
        if (Maison.isMaisonSet(setId)) Maison.set(setId) else Tcgdex.set(setId, langOfSet(setId))

    /**
     * La fiche d'une carte : du catalogue maison, ou de TCGdex dans la langue
     * de son extension [setId]. On demande l'extension plutôt que de la
     * déduire de l'identifiant de la carte : « 2018sm-1 » (édition
     * américaine) et « 2018sm-fr-1 » (édition française) commencent tous deux
     * par « 2018sm- ».
     */
    suspend fun card(cardId: String, setId: String): Card =
        if (Maison.isMaisonSet(setId)) Maison.card(cardId) else Tcgdex.card(cardId, langOfSet(setId))

    /** Vrai si l'extension est en anglais : lue en anglais chez TCGdex, ou extension maison en anglais. */
    fun isEnglish(setId: String): Boolean = isEnglishSet(setId) || Maison.isEnglish(setId)

    /**
     * Toutes les extensions en bref, pour leur nom et leur total imprimé : les
     * françaises, les anglaises du classement, et les extensions maison.
     */
    suspend fun allSetBriefs(): List<CardSetBrief> =
        Tcgdex.allSets(Lang.FR) + englishSetBriefs() + Maison.extensions().map { it.brief }

    /** Les extensions du classement que TCGdex n'a qu'en anglais. */
    private suspend fun englishSetBriefs(): List<CardSetBrief> =
        Tcgdex.allSets(Lang.EN).filter { isEnglishSet(it.id) }

    /** Lit et range les extensions TCGdex (règles décrites en tête de Classement.kt). */
    private suspend fun loadLayout(): Layout = coroutineScope {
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

        // Extensions masquées (HIDDEN_SETS) et rangées par PLACEMENTS : hors de leur série.
        fun setsOf(serieIds: List<String>): MutableList<CardSetBrief> =
            serieIds.flatMap { setsBySerie[it].orEmpty() }
                .filter { it.id !in placed && it.id !in HIDDEN_SETS }
                .toMutableList()

        // Extensions de chaque bloc, de la plus ancienne à la plus récente.
        val chronological = mutableMapOf<String, MutableList<CardSetBrief>>()
        ownSeries.forEach { chronological[it.id] = setsOf(listOf(it.id)) }
        BOTTOM_BLOCKS.forEach { chronological[it.id] = setsOf(it.series) }

        for (placement in PLACEMENTS) {
            // Bloc absent (série disparue de TCGdex) ou extension introuvable : rangement ignoré.
            val list = chronological[placement.block] ?: continue
            val brief = (if (placement.lang == Lang.EN) englishById else frenchById)[placement.setId] ?: continue
            insertAfter(list, brief, placement.after)
        }
        Layout(ownSeries, chronological)
    }

    /**
     * Les blocs à afficher : le rangement TCGdex, plus les extensions maison,
     * chacune dans le bloc de sa colonne « bloc » (dans l'ordre de leur date
     * de sortie), juste après l'extension de sa colonne « apres », sinon en
     * dernier (la plus récente). Une extension maison dont le bloc n'existe pas
     * est ignorée.
     */
    private fun assemble(layout: Layout, maison: List<MaisonExtension>): List<Block> {
        // Copies modifiables : le rangement gardé en mémoire ne doit pas changer.
        val chronological = layout.chronological.mapValues { (_, sets) -> sets.toMutableList() }
        for (extension in maison.sortedWith(compareBy({ it.releaseDate ?: "" }, { it.brief.id }))) {
            val list = chronological[extension.bloc] ?: continue
            insertAfter(list, extension.brief, extension.apres, missingAtStart = false)
        }

        // Séries TCGdex d'abord, les plus récentes en haut ; puis les blocs du bas.
        val tcgdexBlocks = layout.ownSeries.asReversed().map { serie ->
            Block(serie.id, serie.name, serie.logo, null, null, chronological.getValue(serie.id).reversed())
        }
        val bottomBlocks = BOTTOM_BLOCKS.map { bottom ->
            Block(bottom.id, bottom.name, null, bottom.logo, bottom.badge, chronological.getValue(bottom.id).reversed())
        }
        return (tcgdexBlocks + bottomBlocks).filter { it.sets.isNotEmpty() }
    }

    /**
     * Place [brief] juste après l'extension [after] dans [list] (de la plus
     * ancienne à la plus récente). [after] absent de la liste : en dernier.
     * [after] null : en premier (la plus ancienne), sauf si [missingAtStart]
     * est faux (extensions maison : en dernier, la plus récente).
     */
    private fun insertAfter(
        list: MutableList<CardSetBrief>,
        brief: CardSetBrief,
        after: String?,
        missingAtStart: Boolean = true,
    ) {
        val index = when (after) {
            null -> if (missingAtStart) 0 else list.size
            else -> list.indexOfFirst { it.id == after }.let { found -> if (found < 0) list.size else found + 1 }
        }
        list.add(index, brief)
    }
}
