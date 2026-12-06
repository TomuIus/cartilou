package io.github.tomuius.cartilou.data.catalogue

import java.security.MessageDigest

// Images de Poképédia (https://www.pokepedia.fr), le wiki Pokémon français,
// pour ce que TCGdex n'a pas (décisions du 06/12/2026) :
// - les images des cartes sans image française chez TCGdex : scans de cartes
//   françaises, nommés « Carte <extension> <numéro>.png » ;
// - les symboles des extensions sans symbole (ou avec une adresse morte) chez
//   TCGdex : « Symbole <extension> JCC.png ».
// Ordre des images d'une carte (choix de l'utilisateur, 06/12/2026) : TCGdex
// en français, sinon Poképédia, sinon TCGdex en anglais (voir Catalogue.kt).
//
// L'adresse d'un fichier se calcule sans rien demander au site : MediaWiki
// (le logiciel de Poképédia) range chaque fichier dans un dossier tiré du
// calcul MD5 de son nom (vérifié le 06/12/2026 sur une soixantaine de
// fichiers, voir fileUrl). Les vignettes (« thumb ») sont des copies réduites,
// bien plus légères que les originaux (0,8 à 1,4 Mo).
//
// Le nom d'extension et l'écriture des numéros changent d'une extension à
// l'autre : d'où les tables ci-dessous, construites le 06/12/2026 avec l'API
// de Poképédia. Chaque carte sans image chez TCGdex y a été cherchée :
// 2 852 trouvées sur 2 853 ; nom de la carte vérifié sur 192 d'entre elles.
// Une nouvelle extension sans image ou sans symbole chez TCGdex est à ajouter
// à la main.
//
// À savoir : chaque image est téléchargée depuis le serveur de Poképédia, un
// wiki tenu par des bénévoles (négligeable pour un seul utilisateur ; à revoir
// avant une éventuelle publication de l'appli, comme les images elles-mêmes,
// propriété de Pokémon).

object Pokepedia {

    /** Le début des adresses des fichiers de Poképédia. */
    private const val IMAGES = "https://www.pokepedia.fr/images/"

    /** Largeur des vignettes : celle des petites images de TCGdex (245 × 337) et une grande pour la fiche. */
    private const val LOW_WIDTH = 245
    private const val HIGH_WIDTH = 600

    /** Comment Poképédia écrit le numéro d'une carte, d'après celui de TCGdex. */
    private enum class Numbering {
        /** Tel quel (« 1 », « DP01 », « SV001 », « TG01 »). */
        AS_IS,

        /** Numéro sur trois chiffres (« 3 » → « 003 »). */
        PAD3,

        /** Sans les zéros en tête du nombre (« H01 » → « H1 »). */
        STRIP_ZEROS,
    }

    /** Les images d'une extension : « Carte [name] <numéro>.png ». */
    private class Cards(val name: String, val numbering: Numbering = Numbering.AS_IS)

    /**
     * Les extensions TCGdex (en français) dont des cartes n'ont pas d'image
     * chez TCGdex, avec le nombre de ces cartes trouvées chez Poképédia le
     * 06/12/2026. Pas trouvées : la 33b de McDonald's 2019 ; les
     * lithographies d'HeartGold SoulSilver (« ONE »…), les cartes « A »
     * jaunes de XY, la Collection Classique de Célébrations et celle du 30ᵉ
     * Anniversaire, McDonald's 2022 et 2023.
     */
    private val CARDS: Map<String, Cards> = mapOf(
        "basep" to Cards("Promo Wizards"), // Wizards Black Star Promos : 26/26 (scans anglais, cartes jamais sorties en France)
        "np" to Cards("Promo Nintendo", Numbering.PAD3), // Promo Nintendo : 21/21
        "tk-ex-latio" to Cards("EX Kit Dresseur Latios"), // EX Kit dresseur (Latios) : 10/10
        "tk-ex-latia" to Cards("EX Kit Dresseur Latias"), // EX Kit dresseur (Latias) : 10/10
        "exu" to Cards("EX Forces Cachées"), // EX Forces Cachées Collection Zarbi : 28/28
        "tk-ex-p" to Cards("EX Kit Dresseur 2 Posipi"), // EX Kit dresseur (Positi) : 12/12
        "tk-ex-m" to Cards("EX Kit Dresseur 2 Négapi"), // EX Kit dresseur (Négapi) : 12/12
        "dpp" to Cards("Promo DP"), // Promo DP : 42/42
        "dp1" to Cards("Diamant & Perle"), // Diamant & Perle : 130/130
        "dp2" to Cards("Diamant & Perle Trésors Mystérieux"), // Trésors Mystérieux : 124/124
        "tk-dp-m" to Cards("Diamant & Perle Kit Dresseur Manaphy"), // DP Kit dresseur (Manaphy) : 12/12
        "tk-dp-l" to Cards("Diamant & Perle Kit Dresseur Lucario"), // DP Kit dresseur (Lucario) : 11/11
        "dp4" to Cards("Diamant & Perle Duels au sommet"), // Duels au Sommets : 106/106
        "dp5" to Cards("Diamant & Perle Aube Majestueuse"), // Aube Majestueuse : 100/100
        "dp6" to Cards("Diamant & Perle Éveil des Légendes"), // Éveil des Légendes : 146/146
        "dp7" to Cards("Diamant & Perle Tempête"), // Tempête : 106/106
        "hgssp" to Cards("Promo HGSS"), // Promo HGSS : 25/25
        "tk-hs-r" to Cards("HS Kit du Dresseur Raichu"), // HS Kit du dresseur (Raichu) : 30/30
        "tk-hs-g" to Cards("HS Kit du Dresseur Léviator"), // HS Kit du dresseur (Léviator) : 30/30
        "col1" to Cards("L'Appel des Légendes"), // L'appel des Légendes : 106/106
        "2011bw" to Cards("Collection McDonald's 2011"), // Collection McDonald's 2011 : 12/12
        "tk-bw-e" to Cards("Noir & Blanc Kit du Dresseur Minotaupe"), // BW Kit du dresseur (Minitaupe) : 30/30
        "tk-bw-z" to Cards("Noir & Blanc Kit du Dresseur Zoroark"), // BW Kit du dresseur (Zoroark) : 30/30
        "2012bw" to Cards("Collection McDonald's 2012"), // Collection McDonald's 2012 : 12/12
        "xyp" to Cards("Promo XY"), // Promo XY : 2/2
        "2013bw" to Cards("Collection McDonald's 2013"), // Collection McDonald's 2013 : 12/12
        "tk-xy-sy" to Cards("XY Kit du Dresseur Nymphali"), // XY Kit du dresseur (Nymphali) : 30/30
        "tk-xy-n" to Cards("XY Kit du Dresseur Bruyverne"), // XY Kit du dresseur (Bruyverne) : 30/30
        "2014xy" to Cards("Collection McDonald's 2014"), // Collection McDonald's 2014 : 12/12
        "tk-xy-w" to Cards("XY Kit du Dresseur Grodoudou"), // XY Kit du dresseur (Grodoudou) : 30/30
        "tk-xy-b" to Cards("XY Kit du Dresseur Scalproie"), // XY Kit du dresseur (Scalproie) : 30/30
        "tk-xy-latia" to Cards("XY Kit du Dresseur Latias"), // XY Kit du dresseur (Latias) : 30/30
        "tk-xy-latio" to Cards("XY Kit du Dresseur Latios"), // XY Kit du dresseur (Latios) : 30/30
        "2015xy" to Cards("Collection McDonald's 2015"), // Collection McDonald's 2015 : 12/12
        "tk-xy-p" to Cards("XY Kit du Dresseur Pikachu Catcheur"), // XY Kit du dresseur (Pikachu Libre) : 30/30
        "tk-xy-su" to Cards("XY Kit du Dresseur Suicune"), // XY Kit du dresseur (Suicune) : 30/30
        "2016xy" to Cards("Collection McDonald's 2016"), // Collection McDonald's 2016 : 12/12
        "smp" to Cards("Promo SM"), // Promo SM : 248/248
        "tk-sm-l" to Cards("Soleil et Lune Kit du Dresseur Lougaroc"), // SM Kit du dresseur (Lougarox) : 18/18
        "tk-sm-r" to Cards("Soleil et Lune Kit du Dresseur Raichu d'Alola"), // SM Kit du dresseur (Raichu d'Alola) : 19/19
        "2017sm" to Cards("Collection McDonald's 2017"), // Collection McDonald's 2017 : 12/12
        "sm3.5" to Cards("Légendes Brillantes"), // Légendes Brillantes : 78/78
        "2018sm-fr" to Cards("Collection McDonald's 2018 (France)"), // Collection McDonald's 2018 : 40/40
        "sm7.5" to Cards("Majesté des Dragons"), // Majesté Des Dragons : 78/78
        "det1" to Cards("Détective Pikachu"), // Détective Pikachu : 18/18
        "sm10" to Cards("Soleil et Lune Alliance Infaillible"), // Alliance Infaillible : 38/38
        "sm11" to Cards("Soleil et Lune Harmonie des Esprits"), // Harmonie des Esprits : 69/69
        "sm115" to Cards("Destinées Occultes"), // Destinées Occultes : 69/69
        "sma" to Cards("Destinées Occultes"), // Destinées Occultes Coffre Étincelant : 94/94
        "2019sm-fr" to Cards("Collection McDonald's 2019 (France)"), // Collection McDonald's 2019 : 40/41
        "swshp" to Cards("Promo SWSH"), // Promo SWSH : 16/16
        "2021swsh" to Cards("Collection McDonald's 2021"), // Collection McDonald's 2021 : 25/25
        "swsh4.5sv" to Cards("Destinées Radieuses"), // Destinées Radieuses Coffre Étincelant : 122/122
        "cel25" to Cards("Célébrations", Numbering.PAD3), // Célébrations : 1/1
        "swsh9tg" to Cards("Épée et Bouclier Stars Étincelantes"), // Stars Étincelantes Galerie de Dresseurs : 30/30
        "swsh10tg" to Cards("Épée et Bouclier Astres Radieux"), // Astres Radieux Galerie de Dresseurs : 30/30
        "swsh11tg" to Cards("Épée et Bouclier Origine Perdue"), // Origine Perdue Galerie de Dresseurs : 30/30
        "swsh12tg" to Cards("Épée et Bouclier Tempête Argentée"), // Tempête Argentée Galerie de Dresseurs : 30/30
        "swsh12.5gg" to Cards("Zénith Suprême"), // Zénith Suprême Galerie Galaroise : 70/70
        "svp" to Cards("Promo SV"), // SVP Black Star Promos : 32/32
        "sve" to Cards("Écarlate et Violet Énergie de base"), // Écarlate et Violet Énergie : 24/24
        "2024sv" to Cards("Collection McDonald's 2024", Numbering.PAD3), // Collection McDonald's 2024 : 15/15
        "mee" to Cards("Méga-Évolution Énergie de base"), // Méga-Évolution Énergie : 16/16
        "mep" to Cards("Promo ME"), // MEP Black Star Promos : 115/115
        "ecard2" to Cards("Aquapolis", Numbering.STRIP_ZEROS), // Aquapolis (cartes holo H1 à H32) : 14/14
    )

    /**
     * Les extensions affichées sans symbole chez TCGdex, ou dont l'adresse ne
     * mène à rien (constaté le 06/12/2026) : « Symbole <nom> JCC.png » chez
     * Poképédia, tous vérifiés. Pas trouvés : McDonald's 2022 et 2023, le
     * Poké Card Creator Pack (ex5.5). Le Set de Base n'a pas de symbole sur
     * les cartes. McDonald's 2019 (anglais) : même symbole que l'édition
     * française (fichier « International » redirigé vers celui-ci).
     */
    private val SYMBOLS: Map<String, String> = mapOf(
        "tk-ex-latio" to "EX Kit Dresseur Latios",
        "tk-ex-latia" to "EX Kit Dresseur Latias",
        "tk-ex-p" to "EX Kit Dresseur 2 Posipi",
        "tk-ex-m" to "EX Kit Dresseur 2 Négapi",
        "tk-dp-m" to "Diamant & Perle Kit Dresseur Manaphy",
        "tk-dp-l" to "Diamant & Perle Kit Dresseur Lucario",
        "tk-hs-r" to "HS Kit du Dresseur Raichu",
        "tk-hs-g" to "HS Kit du Dresseur Léviator",
        "2011bw" to "Collection McDonald's 2011",
        "tk-bw-e" to "Noir & Blanc Kit du Dresseur Minotaupe",
        "tk-bw-z" to "Noir & Blanc Kit du Dresseur Zoroark",
        "2012bw" to "Collection McDonald's 2012",
        "2013bw" to "Collection McDonald's 2013",
        "tk-xy-sy" to "XY Kit du Dresseur Nymphali",
        "tk-xy-n" to "XY Kit du Dresseur Bruyverne",
        "2014xy" to "Collection McDonald's 2014",
        "tk-xy-w" to "XY Kit du Dresseur Grodoudou",
        "tk-xy-b" to "XY Kit du Dresseur Scalproie",
        "tk-xy-latia" to "XY Kit du Dresseur Latias",
        "tk-xy-latio" to "XY Kit du Dresseur Latios",
        "2015xy" to "Collection McDonald's 2015",
        "tk-xy-p" to "XY Kit du Dresseur Pikachu Catcheur",
        "tk-xy-su" to "XY Kit du Dresseur Suicune",
        "2016xy" to "Collection McDonald's 2016",
        "tk-sm-l" to "Soleil et Lune Kit du Dresseur Lougaroc",
        "tk-sm-r" to "Soleil et Lune Kit du Dresseur Raichu d'Alola",
        "2017sm" to "Collection McDonald's 2017",
        "sm3.5" to "Légendes Brillantes",
        "2018sm-fr" to "Collection McDonald's 2018 (France)",
        "sm7.5" to "Majesté des Dragons",
        "2019sm-fr" to "Collection McDonald's 2019 (France)",
        "2021swsh" to "Collection McDonald's 2021",
        "svp" to "Promo SV",
        "sve" to "Écarlate et Violet Énergie de base",
        "sv07" to "Écarlate et Violet Couronne Stellaire",
        "sv08" to "Écarlate et Violet Étincelles Déferlantes",
        "2024sv" to "Collection McDonald's 2024",
        "sv08.5" to "Écarlate et Violet Évolutions Prismatiques",
        "mee" to "Méga-Évolution Énergie de base",
        "mep" to "Promo ME",
        "me02" to "Méga-Évolution Flammes Fantasmagoriques",
        "me05" to "Méga-Évolution Nuit Noire",
        "30th" to "30e Anniversaire",
        "me06" to "Méga-Évolution Règne Delta",
        "2018sm" to "Collection McDonald's 2018 (International)",
        "2019sm" to "Collection McDonald's 2019 (France)",
        "bog" to "Best of Game",
    )

    /**
     * L'image Poképédia de la carte [localId] (numéro TCGdex) de l'extension
     * [setId], ou null si l'extension n'est pas dans la table. L'adresse est
     * celle de l'original ; [imageUrls] en tire les vignettes.
     */
    fun cardImage(setId: String, localId: String): String? {
        val cards = CARDS[setId] ?: return null
        return fileUrl("Carte ${cards.name} ${number(localId, cards.numbering)}.png")
    }

    /** Le symbole Poképédia de l'extension [setId], ou null. */
    fun symbol(setId: String): String? = SYMBOLS[setId]?.let { fileUrl("Symbole $it JCC.png") }

    /** Vrai si [url] est une image de Poképédia (calculée par [cardImage]). */
    fun isPokepediaImage(url: String): Boolean = url.startsWith(IMAGES)

    /**
     * Les adresses à essayer pour l'image Poképédia [url], en petite
     * (« low ») ou grande (« high ») qualité : la vignette à la bonne largeur,
     * puis l'original (une vignette plus large que l'original n'existe pas).
     */
    fun imageUrls(url: String, quality: String): List<String> {
        val width = if (quality == "high") HIGH_WIDTH else LOW_WIDTH
        val path = url.removePrefix(IMAGES) // « b/bf/Carte_Diamant_%26_Perle_1.png »
        val file = path.substringAfterLast('/')
        return listOf("${IMAGES}thumb/$path/${width}px-$file", url)
    }

    /**
     * L'adresse d'un fichier de Poképédia d'après son nom, comme MediaWiki la
     * construit : espaces remplacés par « _ », puis dossiers « a/ab/ » tirés
     * des deux premiers caractères du calcul MD5 de ce nom (en UTF-8).
     * Exemple : « Carte Diamant & Perle 1.png » →
     * « …/images/b/bf/Carte_Diamant_%26_Perle_1.png ».
     */
    internal fun fileUrl(fileName: String): String {
        val name = fileName.replace(' ', '_')
        val md5 = MessageDigest.getInstance("MD5").digest(name.toByteArray(Charsets.UTF_8))
        val hex = md5.joinToString("") { "%02x".format(it.toInt() and 0xFF) }
        return "$IMAGES${hex[0]}/${hex.substring(0, 2)}/${encode(name)}"
    }

    /** Le numéro écrit comme chez Poképédia. TCGdex écrit « %3F » le « ? » de la Collection Zarbi. */
    private fun number(localId: String, numbering: Numbering): String {
        val n = localId.replace("%3F", "?")
        return when (numbering) {
            Numbering.AS_IS -> n
            Numbering.PAD3 -> if (n.all { it in '0'..'9' }) n.padStart(3, '0') else n
            Numbering.STRIP_ZEROS -> n.replace(LEADING_ZEROS, "$1")
        }
    }

    /** Les zéros en tête du nombre, après d'éventuelles lettres (« H01 », « 007 »). */
    private val LEADING_ZEROS = Regex("""^(\D*)0+(?=\d)""")

    private const val HEX_DIGITS = "0123456789ABCDEF"

    /**
     * Encode un nom pour une adresse : lettres et chiffres non accentués, « - »,
     * « _ », « . » et « ~ » gardés ; tout le reste écrit « %XX » octet par
     * octet en UTF-8 (« é » → « %C3%A9 », « & » → « %26 »), comme Poképédia.
     */
    private fun encode(name: String): String = buildString {
        for (byte in name.toByteArray(Charsets.UTF_8)) {
            val code = byte.toInt() and 0xFF
            val char = code.toChar()
            if (code < 128 && (char.isLetterOrDigit() || char in "-_.~")) {
                append(char)
            } else {
                append('%').append(HEX_DIGITS[code shr 4]).append(HEX_DIGITS[code and 15])
            }
        }
    }
}
