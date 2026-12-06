package io.github.tomuius.cartilou.data.catalogue

import android.util.Log
import androidx.annotation.DrawableRes
import io.github.tomuius.cartilou.data.tcgdex.Card
import io.github.tomuius.cartilou.data.tcgdex.CardBrief
import io.github.tomuius.cartilou.data.tcgdex.CardCount
import io.github.tomuius.cartilou.data.tcgdex.CardSet
import io.github.tomuius.cartilou.data.tcgdex.CardSetBrief
import io.github.tomuius.cartilou.data.tcgdex.Lang
import io.github.tomuius.cartilou.data.tcgdex.SerieBrief
import io.github.tomuius.cartilou.data.tcgdex.Tcgdex
import kotlinx.coroutines.CancellationException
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
     * bloc (séries TCGdex et blocs du bas), de la plus ancienne à la plus récente ;
     * [subsByParent] : les sous-collections de chaque extension parente
     * (MERGED_SETS) qui existent chez TCGdex ; [englishBySet] : pour chaque
     * extension de COMPLETED_IN_ENGLISH, son équivalent anglais chez TCGdex.
     */
    private class Layout(
        val ownSeries: List<SerieBrief>,
        val chronological: Map<String, List<CardSetBrief>>,
        val subsByParent: Map<String, List<CardSetBrief>>,
        val englishBySet: Map<String, CardSetBrief>,
    )

    private val lock = Mutex()

    /**
     * Le rangement TCGdex, gardé en mémoire tant que l'appli est ouverte (null
     * avant le premier chargement réussi). @Volatile : lu sans verrou par
     * [mergedSubs].
     */
    @Volatile
    private var cachedLayout: Layout? = null

    /** Le rangement TCGdex : celui gardé en mémoire, sinon lu (voir [blocks]). */
    private suspend fun layout(): Layout = lock.withLock { cachedLayout ?: loadLayout().also { cachedLayout = it } }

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
    suspend fun blocks(): List<Block> = assemble(layout(), Maison.extensions())

    /** Un bloc d'après son identifiant. */
    suspend fun block(id: String): Block =
        blocks().firstOrNull { it.id == id } ?: throw NoSuchElementException("Série introuvable : $id")

    /**
     * Une extension et ses cartes : du catalogue maison (dans son ordre à
     * lui), ou de TCGdex dans sa langue (voir Classement.kt), remises dans
     * l'ordre des numéros ([numberOrder]). Pour une extension de
     * COMPLETED_IN_ENGLISH, les cartes que TCGdex n'a qu'en anglais sont
     * ajoutées à leur place ; pour une extension parente (MERGED_SETS), les
     * cartes de ses sous-collections suivent les siennes (décisions du
     * 06/12/2026). Le total compte alors tout. Les cartes sans image chez
     * TCGdex prennent celle de Poképédia ou l'image anglaise ([withImages]).
     */
    suspend fun set(setId: String): CardSet {
        if (Maison.isMaisonSet(setId)) return Maison.set(setId)
        val base = Tcgdex.set(setId, langOfSet(setId))
        val baseCards = withImages(setId, base.cards)
        if (setId !in COMPLETED_IN_ENGLISH && subSetsOf(setId).isEmpty()) {
            return base.copy(cards = numberOrder(baseCards))
        }
        val layout = layout()
        // Les cartes qui manquent en français, lues en anglais (mêmes identifiants
        // dans les deux langues, d'après la documentation de TCGdex).
        val english = layout.englishBySet[setId]?.let { Tcgdex.set(it.id, Lang.EN) }
        val frenchIds = base.cards.map { it.id }.toSet()
        val ownCards = baseCards + english?.cards.orEmpty().filter { it.id !in frenchIds }
        val subs = layout.subsByParent[setId].orEmpty().map { Tcgdex.set(it.id, langOfSet(it.id)) }
        val count = base.cardCount ?: CardCount()
        return base.copy(
            cards = numberOrder(ownCards) + subs.flatMap { numberOrder(withImages(it.id, it.cards)) },
            cardCount = count.copy(
                total = mergedTotal(listOf(count.total, english?.cardCount?.total), subs.map { it.cardCount?.total }),
            ),
        )
    }

    /**
     * La fiche d'une carte : du catalogue maison, ou de TCGdex dans la langue
     * de son extension [setId]. On demande l'extension plutôt que de la
     * déduire de l'identifiant de la carte : « 2018sm-1 » (édition
     * américaine) et « 2018sm-fr-1 » (édition française) commencent tous deux
     * par « 2018sm- ».
     *
     * [setId] peut être l'extension parente d'une carte de sous-collection
     * (« sm115 » pour « sma-SV1 ») : on retrouve d'abord sa vraie extension.
     * Carte d'une extension de COMPLETED_IN_ENGLISH que TCGdex n'a pas en
     * français : sa fiche anglaise, avec le nom français de l'extension et une
     * note qui le signale.
     * Carte française sans image chez TCGdex : celle de Poképédia, sinon
     * l'image anglaise (comme dans [set]).
     */
    suspend fun card(cardId: String, setId: String): Card {
        if (Maison.isMaisonSet(setId)) return Maison.card(cardId)
        val realSetId = realSetOf(cardId, setId)
        if (realSetId in COMPLETED_IN_ENGLISH) {
            val french = Tcgdex.set(realSetId, Lang.FR)
            if (french.cards.none { it.id == cardId }) {
                val english = Tcgdex.card(cardId, Lang.EN)
                return english.copy(set = english.set.copy(name = french.name), note = ENGLISH_CARD_NOTE)
            }
        }
        val card = Tcgdex.card(cardId, langOfSet(realSetId))
        if (card.image != null || langOfSet(realSetId) != Lang.FR) return card
        return card.copy(image = Pokepedia.cardImage(realSetId, card.localId) ?: englishImages(realSetId)[cardId])
    }

    /**
     * Toutes les cartes TCGdex en français, en bref, pour le scan : avec le
     * scan de Poképédia pour celles que TCGdex n'a pas en image (06/12/2026),
     * pour les afficher dans les cartes scannées et comparer leur image à la
     * photo. Pas d'image anglaise ici : il faudrait lire toute la liste
     * anglaise (plusieurs Mo) ; Poképédia couvre presque tout.
     * Tous les identifiants de carte finissent par « -<numéro> » (vérifié le
     * 06/12/2026 sur les 22 349 cartes françaises).
     */
    suspend fun allCards(): List<CardBrief> =
        Tcgdex.allCards(Lang.FR).map { card -> card.withPokepediaImage(card.id.removeSuffix("-${card.localId}")) }

    /**
     * Les images qui manquent aux cartes [cards] de l'extension TCGdex
     * [setId], si elle est en français (choix de l'utilisateur, 06/12/2026) :
     * le scan de Poképédia s'il est connu (Pokepedia.kt), sinon l'image
     * anglaise de TCGdex, sinon rien (« pas d'image »).
     */
    private suspend fun withImages(setId: String, cards: List<CardBrief>): List<CardBrief> {
        if (langOfSet(setId) != Lang.FR || cards.all { it.image != null }) return cards
        val withPokepedia = cards.map { it.withPokepediaImage(setId) }
        if (withPokepedia.all { it.image != null }) return withPokepedia
        val english = englishImages(setId)
        return withPokepedia.map { card -> if (card.image != null) card else card.copy(image = english[card.id]) }
    }

    /** La carte, avec le scan de Poképédia si TCGdex n'a pas d'image. */
    private fun CardBrief.withPokepediaImage(setId: String): CardBrief =
        if (image != null) this else copy(image = Pokepedia.cardImage(setId, localId))

    /**
     * Les images anglaises des cartes de l'extension [setId] chez TCGdex,
     * d'après leur identifiant (le même dans les deux langues). Vide si
     * TCGdex n'a pas l'extension en anglais (McDonald's 2013, éditions
     * françaises de 2018 et 2019…) ou sans réseau : une image en moins ne
     * doit pas empêcher d'afficher l'extension.
     */
    private suspend fun englishImages(setId: String): Map<String, String> = try {
        Tcgdex.set(setId, Lang.EN).cards.mapNotNull { card -> card.image?.let { card.id to it } }.toMap()
    } catch (e: CancellationException) {
        throw e
    } catch (e: Exception) {
        Log.w("Cartilou", "Images anglaises de $setId non lues : $e")
        emptyMap()
    }

    /**
     * Les sous-collections rangées à la fin de l'extension [parentId]
     * (MERGED_SETS), en bref ; vide si le rangement n'est pas encore lu (il
     * l'est dès qu'une liste d'extensions s'affiche).
     */
    fun mergedSubs(parentId: String): List<CardSetBrief> = cachedLayout?.subsByParent?.get(parentId).orEmpty()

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
        val englishAll = Tcgdex.allSets(Lang.EN).associateBy { it.id }
        val englishById = englishAll.filterKeys { isEnglishSet(it) }
        val frenchById = setsBySerie.values.flatten().associateBy { it.id }

        // Sous-collections (MERGED_SETS), dans la langue de leur extension : celles
        // que TCGdex n'a pas sont ignorées.
        val subsByParent: Map<String, List<CardSetBrief>> = MERGED_SETS.entries
            .mapNotNull { (sub, parent) ->
                val brief = (if (langOfSet(sub) == Lang.EN) englishById else frenchById)[sub]
                brief?.let { parent to it }
            }
            .groupBy({ it.first }, { it.second })
        // Équivalents anglais des extensions complétées en anglais.
        val englishBySet: Map<String, CardSetBrief> =
            COMPLETED_IN_ENGLISH.mapNotNull { id -> englishAll[id]?.let { id to it } }.toMap()

        // Le total d'une extension parente compte ses sous-collections ; celui
        // d'une extension complétée, ses cartes anglaises (comme set()).
        fun adjusted(brief: CardSetBrief): CardSetBrief {
            val subs = subsByParent[brief.id].orEmpty()
            val english = englishBySet[brief.id]
            if (subs.isEmpty() && english == null) return brief
            val count = brief.cardCount ?: CardCount()
            val total = mergedTotal(listOf(count.total, english?.cardCount?.total), subs.map { it.cardCount?.total })
            return brief.copy(cardCount = count.copy(total = total))
        }

        // Extensions rangées par PLACEMENTS : retirées de leur série TCGdex.
        val placed = PLACEMENTS.map { it.setId }.toSet()
        // Séries reprises par un bloc du bas : elles ne forment pas leur propre bloc.
        val absorbed = BOTTOM_BLOCKS.flatMap { it.series }.toSet()
        val ownSeries = series.filter { it.id !in absorbed }

        // Extensions masquées (HIDDEN_SETS), rangées par PLACEMENTS et
        // sous-collections (MERGED_SETS) : hors de leur série.
        fun setsOf(serieIds: List<String>): MutableList<CardSetBrief> =
            serieIds.flatMap { setsBySerie[it].orEmpty() }
                .filter { it.id !in placed && it.id !in HIDDEN_SETS && it.id !in MERGED_SETS }
                .map(::adjusted)
                .toMutableList()

        // Extensions de chaque bloc, de la plus ancienne à la plus récente.
        val chronological = mutableMapOf<String, MutableList<CardSetBrief>>()
        ownSeries.forEach { chronological[it.id] = setsOf(listOf(it.id)) }
        BOTTOM_BLOCKS.forEach { chronological[it.id] = setsOf(it.series) }

        for (placement in PLACEMENTS) {
            // Bloc absent (série disparue de TCGdex) ou extension introuvable : rangement ignoré.
            val list = chronological[placement.block] ?: continue
            val brief = (if (placement.lang == Lang.EN) englishById else frenchById)[placement.setId] ?: continue
            insertAfter(list, adjusted(brief), placement.after)
        }

        // Les promos tout en bas de leur bloc : en tête de liste, la plus
        // « ancienne » (l'affichage met les plus récentes en haut).
        for (list in chronological.values) {
            val promos = list.filter { it.id in PROMO_SETS }
            list.removeAll { it.id in PROMO_SETS }
            list.addAll(0, promos)
        }
        Layout(ownSeries, chronological, subsByParent, englishBySet)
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

/** La note des fiches lues en anglais dans une extension complétée en anglais (COMPLETED_IN_ENGLISH). */
private const val ENGLISH_CARD_NOTE = "Carte en anglais : TCGdex ne la propose pas en français."

/**
 * Le total d'une extension : le plus grand de ses totaux ([own] : en
 * français et, pour une extension complétée, en anglais), plus ceux de ses
 * sous-collections ([subs]). Les totaux inconnus (null) sont ignorés ; null
 * si aucun n'est connu.
 */
private fun mergedTotal(own: List<Int?>, subs: List<Int?>): Int? {
    val all = listOfNotNull(own.filterNotNull().maxOrNull()) + subs.filterNotNull()
    return if (all.isEmpty()) null else all.sum()
}

/**
 * Les cartes dans l'ordre des numéros (demande de l'utilisateur, 06/12/2026) :
 * TCGdex les range comme des textes (« BW10 », « BW100 », « BW11 »…,
 * constaté le 06/12/2026 dans Promo BW, Promo XY, Promo SM, Legendary
 * Treasures et le Coffre Étincelant de Destinées Occultes). Si un numéro n'a
 * aucun chiffre (Collection Zarbi : « A », « ! »… ; 30ᵉ Anniversaire :
 * « B », « G », « R »), l'ordre de TCGdex est gardé tel quel.
 * « sortedWith » garde l'ordre de départ entre deux numéros égaux.
 */
private fun numberOrder(cards: List<CardBrief>): List<CardBrief> =
    if (cards.all { card -> card.localId.any { it in '0'..'9' } }) {
        cards.sortedWith { a, b -> compareNumbers(a.localId, b.localId) }
    } else {
        cards
    }

/** Un numéro découpé en morceaux de chiffres et d'autres caractères : « XY150a » → « XY », « 150 », « a ». */
private val NUMBER_PARTS = Regex("""\d+|\D+""")

/**
 * Compare deux numéros de cartes morceau par morceau : les chiffres comme des
 * nombres (« 9 » avant « 10 », « 007 » comme « 7 »), avant les lettres
 * (« 115 » avant « RC1 ») ; les lettres par ordre alphabétique. Testé le
 * 06/12/2026 sur les numéros de TCGdex (copie de la fonction en Java).
 */
private fun compareNumbers(a: String, b: String): Int {
    val x = NUMBER_PARTS.findAll(a).map { it.value }.toList()
    val y = NUMBER_PARTS.findAll(b).map { it.value }.toList()
    for (i in 0 until minOf(x.size, y.size)) {
        val result = comparePart(x[i], y[i])
        if (result != 0) return result
    }
    return x.size.compareTo(y.size)
}

private fun comparePart(a: String, b: String): Int {
    val aIsNumber = a[0] in '0'..'9'
    val bIsNumber = b[0] in '0'..'9'
    return when {
        aIsNumber && bIsNumber -> {
            val p = a.trimStart('0')
            val q = b.trimStart('0')
            when {
                p.length != q.length -> p.length.compareTo(q.length)
                p != q -> p.compareTo(q)
                else -> a.length.compareTo(b.length) // « 7 » avant « 007 »
            }
        }
        aIsNumber -> -1
        bIsNumber -> 1
        else -> a.compareTo(b, ignoreCase = true)
    }
}
