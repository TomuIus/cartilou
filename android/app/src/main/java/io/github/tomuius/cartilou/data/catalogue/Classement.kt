package io.github.tomuius.cartilou.data.catalogue

import androidx.annotation.DrawableRes
import io.github.tomuius.cartilou.R
import io.github.tomuius.cartilou.data.tcgdex.Lang

// Le classement des séries de Cartilou (décisions du 29/11/2026, sur le modèle
// des « Séries françaises » de PokéCardex), écrit dans le code (option A, à
// revoir quand on fera le site).
//
// TCGdex range les extensions dans ses propres séries ; Cartilou les regroupe
// à sa façon, en « blocs » : une ligne de la liste des séries = un bloc.
// Règles (appliquées par Catalogue.kt) :
// 1. chaque série TCGdex devient un bloc du même nom, de la plus récente à la
//    plus ancienne, comme avant — sauf les séries masquées (HIDDEN_SERIES) et
//    celles reprises par un bloc du bas (BOTTOM_BLOCKS) ; les extensions
//    masquées (HIDDEN_SETS) n'apparaissent dans aucun bloc ;
// 2. les blocs du bas viennent ensuite, dans l'ordre de BOTTOM_BLOCKS ;
// 3. PLACEMENTS range des extensions ailleurs que dans leur série TCGdex, ou en
//    ajoute que TCGdex n'a qu'en anglais ;
// 4. une extension non citée reste dans le bloc de sa série TCGdex : une
//    nouvelle extension (de TCGdex) se range donc toute seule ;
// 5. un bloc sans extension n'est pas affiché (World Championship et Divers,
//    en attendant de les remplir nous-mêmes, décision du 29/11/2026) ;
// 6. les promos (PROMO_SETS) vont tout en bas de leur bloc (06/12/2026) ;
// 7. les sous-collections (MERGED_SETS) ne forment plus une extension à part :
//    leurs cartes s'ajoutent à la fin de leur extension « parente » (06/12/2026) ;
// 8. les promos de COMPLETED_IN_ENGLISH sont complétées par les cartes que
//    TCGdex n'a qu'en anglais (06/12/2026).
//
// Les identifiants (« base », « gym1 »…) sont ceux de TCGdex, relevés dans son
// API le 29/11/2026, ainsi que les dates données en commentaire.

/** Séries TCGdex jamais affichées. « tcgp » : TCG Pocket, jeu sur téléphone dont les cartes n'existent pas en vrai. */
val HIDDEN_SERIES = setOf("tcgp")

/**
 * Extensions TCGdex jamais affichées (décision du 29/11/2026).
 * « jumbo » : vide chez TCGdex (0 carte, pour 160 annoncées, constaté le
 * 29/11/2026), remplacée par la Jumbo du catalogue maison (cl-jumbo). À retirer
 * d'ici si TCGdex remplit un jour la sienne.
 */
val HIDDEN_SETS = setOf(
    "jumbo",
    // Vides chez TCGdex en français comme en anglais (0 carte, constaté le
    // 06/12/2026), masquées comme Jumbo (06/12/2026). « wp » : W Promotional
    // (7 cartes annoncées). « rc » : Radiant Collection (25 cartes annoncées),
    // dont les cartes RC1 à RC25 sont déjà dans Legendary Treasures (bw11).
    "wp",
    "rc",
)

/**
 * Les promos des blocs principaux, placées tout en bas de leur bloc, sous les
 * extensions (demande de l'utilisateur, 06/12/2026). « np » (Promo Nintendo)
 * l'était déjà (voir PLACEMENTS).
 */
val PROMO_SETS = setOf("basep", "np", "dpp", "hgssp", "bwp", "xyp", "smp", "swshp", "svp", "mep")

/**
 * Les sous-collections et leur extension « parente » (demande de
 * l'utilisateur, 06/12/2026) : elles ne sont plus affichées à part, leurs
 * cartes s'ajoutent à la fin de l'extension parente (grille, avancement,
 * choix de l'extension à scanner). Dans Supabase, une carte garde
 * l'extension de TCGdex (colonne « extension_id », par exemple « sma ») ;
 * l'appli la range avec sa parente (displaySetOf). Identifiants vérifiés dans
 * l'API de TCGdex le 06/12/2026 (les cartes d'une sous-collection commencent
 * par « <sous-collection>- », par exemple « sma-SV1 »).
 */
val MERGED_SETS: Map<String, String> = mapOf(
    "exu" to "ex10", // EX Forces Cachées Collection Zarbi → EX Forces Cachées
    "sma" to "sm115", // Destinées Occultes Coffre Étincelant → Destinées Occultes
    "swsh4.5sv" to "swsh4.5", // Destinées Radieuses Coffre Étincelant → Destinées Radieuses
    "cel25cc" to "cel25", // Célébrations Collection Classique → Célébrations
    "swsh9tg" to "swsh9", // Stars Étincelantes Galerie de Dresseurs → Stars Étincelantes
    "swsh10tg" to "swsh10", // Astres Radieux Galerie de Dresseurs → Astres Radieux
    "swsh11tg" to "swsh11", // Origine Perdue Galerie de Dresseurs → Origine Perdue
    "swsh12tg" to "swsh12", // Tempête Argentée Galerie de Dresseurs → Tempête Argentée
    "swsh12.5gg" to "swsh12.5", // Zénith Suprême Galerie Galaroise → Zénith Suprême
    "30th-c" to "30th", // Collection Classique 30ᵉ Anniversaire → 30ᵉ Anniversaire
)

/** Les sous-collections d'une extension parente, dans l'ordre de MERGED_SETS. */
fun subSetsOf(setId: String): List<String> = MERGED_SETS.filterValues { it == setId }.keys.toList()

/** L'extension sous laquelle l'appli range [setId] : sa parente pour une sous-collection, sinon elle-même. */
fun displaySetOf(setId: String): String = MERGED_SETS[setId] ?: setId

/**
 * L'extension TCGdex réelle d'une carte [cardId] affichée dans l'extension
 * [setId] (la parente, pour une carte de sous-collection) : celle à
 * enregistrer dans Supabase. « 30th-c-001 » commence aussi par « 30th- » :
 * on cherche donc d'abord parmi les sous-collections.
 */
fun realSetOf(cardId: String, setId: String): String =
    subSetsOf(setId).firstOrNull { cardId.startsWith("$it-") } ?: setId

/**
 * Promos que TCGdex n'a pas entières en français, complétées par ses cartes
 * en anglais (option A, choix de l'utilisateur, 06/12/2026) : nom et image
 * anglais, et une note sur la fiche. Constaté le 06/12/2026 : Wizards Black
 * Star 26 cartes sur 53, Promo Nintendo 21/40, Promo DP 42/56, Promo SWSH
 * 301/307, SVP 220/225 (226 en anglais, avec la SVP 500) ; toutes les
 * manquantes existent en anglais. Certaines ne sont peut-être jamais sorties
 * en France (non vérifié).
 */
val COMPLETED_IN_ENGLISH = setOf("basep", "np", "dpp", "swshp", "svp")

/**
 * Extensions TCGdex dont le logo déposé dans le stockage Supabase
 * (« logos/<identifiant>.png ») passe avant celui de TCGdex (décision du
 * 30/11/2026). « swsh3 » : le logo TCGdex de Ténèbres Embrasées est sur fond
 * blanc opaque (seul dans ce cas, vérifié le 30/11/2026), remplacé par la
 * version transparente de Poképédia.
 */
val LOGO_OVERRIDES = setOf("swsh3")

/**
 * Extensions TCGdex sans logo qui reprennent le logo d'une autre extension
 * (décision du 30/11/2026) : les sous-collections, celui de leur extension
 * « parente » ; le Set de Base, son logo anglais. Adresses de TCGdex sans
 * extension de fichier (voir assetUrls), vérifiées le 30/11/2026. Un logo
 * déposé dans le stockage Supabase passe avant (voir SetLogo).
 * Retirées le 06/12/2026 : les sous-collections rangées dans leur parente
 * (MERGED_SETS) et Radiant Collection (masquée), qui ne s'affichent plus.
 */
val LOGO_ALIASES: Map<String, String> = mapOf(
    "base1" to "https://assets.tcgdex.net/en/base/base1/logo", // Set de Base (logo anglais)
    "xya" to "https://assets.tcgdex.net/fr/xy/xy1/logo", // cartes alternatives « A » → XY
    "sve" to "https://assets.tcgdex.net/fr/sv/sv01/logo", // Énergies → Écarlate et Violet
    "mee" to "https://assets.tcgdex.net/fr/me/me01/logo", // Énergies → Méga-Évolution
)

/**
 * Un bloc du bas de la liste.
 * [id] : identifiant propre à Cartilou (ne doit pas être celui d'une série TCGdex).
 * [series] : séries TCGdex (en français) reprises entières, de la plus ancienne à la plus récente.
 * [logo] : image de l'appli (dossier res/drawable-nodpi) ; sinon, une pastille.
 * [badge] : texte de la pastille, s'il faut autre chose que les initiales du nom.
 */
class BottomBlock(
    val id: String,
    val name: String,
    val series: List<String> = emptyList(),
    @param:DrawableRes val logo: Int? = null,
    val badge: String? = null,
)

/**
 * Les blocs du bas, sous EX, dans l'ordre d'affichage.
 *
 * Logos (décisions du 30/11/2026) : aucun chez TCGdex pour ces blocs ; logo
 * officiel quand il en existe un (Wizards, Ligue Pokémon, World Championship ;
 * marques de leurs propriétaires, à vérifier avant une éventuelle
 * publication), sinon un lettrage fait pour
 * Cartilou (res/drawable-nodpi/logo_bloc_*.png : police Archivo Black, licence
 * SIL Open Font License 1.1, lettres inclinées, dégradé et double contour
 * sombre et blanc pour les fonds clair et sombre).
 */
val BOTTOM_BLOCKS = listOf(
    // Séries TCGdex « Base » (renommée), « Neo » et « e-cards ». Logo de Wizards
    // of the Coast fourni par l'utilisateur (illustrations/logo_wizards.png).
    BottomBlock("wizards", "Wizards", series = listOf("base", "neo", "ecard"), logo = R.drawable.logo_wizards),
    BottomBlock("promo", "Promo", logo = R.drawable.logo_bloc_promo),
    // Logo officiel « Pokémon League » (Bulbagarden Archives, « League logo » ;
    // original dans illustrations/logo_ligue.png).
    BottomBlock("ligue", "Ligue Pokémon", series = listOf("pop"), logo = R.drawable.logo_bloc_ligue),
    // Série TCGdex « Autre », qui ne contient que les Cartes Jumbo, vides et
    // masquées (HIDDEN_SETS) : les Jumbo viennent du catalogue maison (cl-jumbo).
    BottomBlock("jumbo", "Jumbo", series = listOf("misc"), logo = R.drawable.logo_bloc_jumbo),
    BottomBlock("kits", "Kit du dresseur", series = listOf("tk"), logo = R.drawable.logo_bloc_kits),
    // Rempli par le catalogue maison (cl-wc2004 à cl-wc2025). Logo officiel
    // « Pokémon World Championships » (Bulbagarden Archives ; original dans
    // illustrations/logo_worlds.png).
    BottomBlock("worlds", "World Championship", logo = R.drawable.logo_bloc_worlds),
    BottomBlock("mcdo", "McDonald's", series = listOf("mc"), logo = R.drawable.logo_bloc_mcdo),
    // Rempli par le catalogue maison : calendriers, Premier Défi, Topps, Lamincards…
    BottomBlock("divers", "Divers", logo = R.drawable.logo_bloc_divers),
)

/**
 * Une extension rangée par Cartilou dans le bloc [block] (identifiant d'un
 * bloc du bas, ou d'une série TCGdex comme « ex »), et lue dans la langue [lang].
 *
 * [after] : l'extension qui la précède dans le temps ; elle est placée juste
 * après. null : elle devient la plus ancienne du bloc (affichée tout en bas).
 * Si [after] n'est pas dans le bloc, elle devient la plus récente (tout en haut).
 *
 * Les rangements s'appliquent dans l'ordre de la liste : [after] peut désigner
 * une extension rangée par une ligne précédente.
 */
class SetPlacement(
    val setId: String,
    val block: String,
    val after: String?,
    val lang: Lang = Lang.FR,
)

/**
 * Les extensions rangées ailleurs que dans leur série TCGdex, et celles que
 * TCGdex n'a qu'en anglais (décisions du 29/11/2026). Pour une extension en
 * anglais, noms et images des cartes sont en anglais.
 */
val PLACEMENTS = listOf(
    // Wizards : extensions absentes en français chez TCGdex (option B).
    SetPlacement("base4", "wizards", after = "base3", lang = Lang.EN), // Base Set 2, 24/02/2000
    SetPlacement("gym1", "wizards", after = "base5", lang = Lang.EN), // Gym Heroes, 14/08/2000
    SetPlacement("gym2", "wizards", after = "gym1", lang = Lang.EN), // Gym Challenge, 16/10/2000
    SetPlacement("lc", "wizards", after = "neo4", lang = Lang.EN), // Legendary Collection, 24/05/2002
    SetPlacement("ecard3", "wizards", after = "ecard2", lang = Lang.EN), // Skyridge, 12/05/2003

    // EX. Promo Nintendo : rangé par TCGdex dans « POP » ; ici en bas d'EX,
    // comme le « Black Star Nintendo » de PokéCardex (option A).
    SetPlacement("np", "ex", after = null),
    SetPlacement("ex7", "ex", after = "ex6", lang = Lang.EN), // Team Rocket Returns, 01/11/2004

    // Platine et Noir & Blanc : extensions seulement en anglais chez TCGdex.
    SetPlacement("pl4", "pl", after = "pl3", lang = Lang.EN), // Arceus, 04/11/2009
    // Legendary Treasures, 06/11/2013 : après Explosion Plasma depuis que
    // Radiant Collection (« rc », vide) est masquée (06/12/2026).
    SetPlacement("bw11", "bw", after = "bw10", lang = Lang.EN),

    // Promo, dans l'ordre des dates. Détective Pikachu : rangé par TCGdex dans Soleil et Lune.
    SetPlacement("si1", "promo", after = null, lang = Lang.EN), // Southern Islands, 31/07/2001
    SetPlacement("bog", "promo", after = "si1", lang = Lang.EN), // Best of game, 01/12/2002
    SetPlacement("ex5.5", "promo", after = "bog", lang = Lang.EN), // Poké Card Creator Pack, 01/07/2004
    SetPlacement("ru1", "promo", after = "ex5.5", lang = Lang.EN), // Pokémon Rumble, 02/12/2009
    SetPlacement("det1", "promo", after = "ru1"), // Détective Pikachu, 29/03/2019
    SetPlacement("fut2020", "promo", after = "det1", lang = Lang.EN), // Pokémon Futsal 2020, 11/09/2020

    // Ligue Pokémon : les POP que TCGdex n'a qu'en anglais.
    SetPlacement("pop5", "ligue", after = "pop4", lang = Lang.EN), // 01/03/2007
    SetPlacement("pop6", "ligue", after = "pop5", lang = Lang.EN), // 01/09/2007
    SetPlacement("pop8", "ligue", after = "pop7", lang = Lang.EN), // 01/09/2008

    // McDonald's : éditions américaines 2018 et 2019 (les éditions françaises
    // sont « 2018sm-fr » et « 2019sm-fr », déjà dans la série TCGdex).
    SetPlacement("2018sm", "mcdo", after = "2018sm-fr", lang = Lang.EN), // 19/10/2018
    SetPlacement("2019sm", "mcdo", after = "2018sm", lang = Lang.EN), // 15/10/2019

    // Mon Premier Combat (« mfb ») : existe en français, mais TCGdex ne l'a qu'en
    // anglais ; il ira avec World Championship et Divers (catalogue maison).
)

/** Les extensions lues en anglais. */
private val ENGLISH_SETS: Set<String> = PLACEMENTS.filter { it.lang == Lang.EN }.map { it.setId }.toSet()

/** La langue dans laquelle lire une extension chez TCGdex. */
fun langOfSet(setId: String): Lang = if (setId in ENGLISH_SETS) Lang.EN else Lang.FR

/** Vrai si l'extension est lue en anglais (pour l'indiquer à l'écran). */
fun isEnglishSet(setId: String): Boolean = setId in ENGLISH_SETS
