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
//    en attendant de les remplir nous-mêmes, décision du 29/11/2026).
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
val HIDDEN_SETS = setOf("jumbo")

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

/** Les blocs du bas, sous EX, dans l'ordre d'affichage. */
val BOTTOM_BLOCKS = listOf(
    // Séries TCGdex « Base » (renommée), « Neo » et « e-cards ». Logo de Wizards
    // of the Coast fourni par l'utilisateur (illustrations/logo_wizards.png).
    BottomBlock("wizards", "Wizards", series = listOf("base", "neo", "ecard"), logo = R.drawable.logo_wizards),
    BottomBlock("promo", "Promo"),
    BottomBlock("ligue", "Ligue Pokémon", series = listOf("pop")),
    // Série TCGdex « Autre », qui ne contient que les Cartes Jumbo, vides et
    // masquées (HIDDEN_SETS) : les Jumbo viennent du catalogue maison (cl-jumbo).
    BottomBlock("jumbo", "Jumbo", series = listOf("misc")),
    BottomBlock("kits", "Kit du dresseur", series = listOf("tk")),
    // Vide chez TCGdex : à remplir nous-mêmes (décision du 29/11/2026).
    BottomBlock("worlds", "World Championship"),
    // Les initiales donneraient « MS » (« McDonald » + « s »).
    BottomBlock("mcdo", "McDonald's", series = listOf("mc"), badge = "McDo"),
    // Vide chez TCGdex : calendriers de l'Avent, Premier Défi, Topps… à remplir nous-mêmes.
    BottomBlock("divers", "Divers"),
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
    SetPlacement("bw11", "bw", after = "rc", lang = Lang.EN), // Legendary Treasures, 06/11/2013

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
