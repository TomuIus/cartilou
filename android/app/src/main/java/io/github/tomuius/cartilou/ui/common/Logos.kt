package io.github.tomuius.cartilou.ui.common

import androidx.compose.foundation.BorderStroke
import androidx.compose.foundation.Image
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Surface
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.layout.ContentScale
import androidx.compose.ui.res.painterResource
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import io.github.tomuius.cartilou.data.catalogue.Block
import io.github.tomuius.cartilou.data.catalogue.LOGO_ALIASES
import io.github.tomuius.cartilou.data.catalogue.LOGO_OVERRIDES
import io.github.tomuius.cartilou.data.catalogue.Maison
import io.github.tomuius.cartilou.data.catalogue.Pokepedia
import io.github.tomuius.cartilou.data.tcgdex.CardSetBrief
import io.github.tomuius.cartilou.data.tcgdex.assetUrls

// Logos des séries (blocs) et des extensions, communs au Catalogue, à Ma
// collection et au choix de l'extension à scanner.
// Sans logo (absent chez TCGdex, ou aucune adresse ne se charge), on affiche
// à la place les initiales du nom dans une pastille (décision du 26/11/2026).

/**
 * Le logo d'un bloc de la liste des séries (voir data/catalogue) : l'image de
 * l'appli s'il en a une (Wizards), sinon le logo de la série chez TCGdex,
 * sinon une pastille (texte choisi dans le classement, ou initiales du nom).
 */
@Composable
fun BlockLogo(block: Block) {
    val modifier = Modifier.size(width = 72.dp, height = 40.dp)
    val res = block.logoRes
    if (res != null) {
        Image(
            painter = painterResource(res),
            contentDescription = null, // purement décoratif : le nom est écrit à côté
            contentScale = ContentScale.Fit,
            modifier = modifier,
        )
    } else {
        FallbackImage(
            urls = assetUrls(block.logoUrl),
            contentDescription = null,
            modifier = modifier,
            onAllFailed = { InitialsBadge(block.badge ?: initials(block.name)) },
        )
    }
}

/**
 * Le logo de l'extension, dans cet ordre (décision du 30/11/2026) : celui de
 * TCGdex (en français, sinon en anglais) ou de la colonne « logo » d'une
 * extension maison ; sinon le fichier « logos/<identifiant>.png » du stockage
 * Supabase ; sinon le logo d'une autre extension (LOGO_ALIASES) ; sinon son
 * symbole (TCGdex, puis Poképédia) ; sinon les initiales de son nom. Pour les
 * extensions de LOGO_OVERRIDES, le fichier Supabase passe avant le logo de TCGdex.
 */
@Composable
fun SetLogo(set: CardSetBrief) {
    val ownLogo = assetUrls(set.logo)
    val storedLogo = Maison.logoUrl(set.id)
    val first = if (set.id in LOGO_OVERRIDES) listOf(storedLogo) + ownLogo else ownLogo + storedLogo
    FallbackImage(
        urls = first + assetUrls(LOGO_ALIASES[set.id]) + symbolUrls(set),
        contentDescription = null,
        modifier = Modifier.size(width = 72.dp, height = 40.dp),
        onAllFailed = { InitialsBadge(initials(set.name)) },
    )
}

/** Taille de la pastille du symbole (choix de Claude, à revoir après des tests). */
private val SYMBOL_SIZE = 32.dp

/**
 * Le symbole d'une extension, celui imprimé en bas à droite des cartes
 * (demande de l'utilisateur, 04/12/2026), pour reconnaître l'extension d'une
 * carte qu'on a en main. Il est posé sur une petite pastille blanche, comme
 * sur la carte : beaucoup de symboles sont noirs et disparaîtraient sur le
 * fond du thème sombre (choix de Claude, non vérifié sur tous les symboles).
 * Rien n'est affiché si l'extension n'a pas de symbole (extensions maison,
 * quelques extensions) ou s'il ne se charge pas.
 */
@Composable
fun SetSymbol(set: CardSetBrief) {
    val urls = symbolUrls(set)
    if (urls.isEmpty()) return
    // Vrai si aucune adresse ne s'est chargée : la pastille disparaît alors.
    var failed by remember(urls) { mutableStateOf(false) }
    if (failed) return
    Surface(
        shape = RoundedCornerShape(6.dp),
        color = Color.White,
        border = BorderStroke(1.dp, MaterialTheme.colorScheme.outlineVariant),
        modifier = Modifier.size(SYMBOL_SIZE),
    ) {
        FallbackImage(
            urls = urls,
            contentDescription = null, // décoratif : le nom de l'extension est écrit à côté
            modifier = Modifier
                .padding(4.dp)
                .fillMaxSize(),
            onAllFailed = { LaunchedEffect(Unit) { failed = true } },
        )
    }
}

/**
 * Les adresses du symbole d'une extension : celui de TCGdex, puis celui de
 * Poképédia pour les extensions que TCGdex n'a pas, ou dont l'adresse ne mène
 * à rien (choix de l'utilisateur, 06/12/2026, voir data/catalogue/Pokepedia.kt).
 */
private fun symbolUrls(set: CardSetBrief): List<String> = assetUrls(set.symbol) + listOfNotNull(Pokepedia.symbol(set.id))

/** La pastille aux initiales, de la taille d'un logo, sur le fond teinté des pastilles. */
@Composable
private fun InitialsBadge(text: String) {
    Surface(
        shape = RoundedCornerShape(8.dp),
        color = MaterialTheme.colorScheme.secondaryContainer,
        contentColor = MaterialTheme.colorScheme.onSecondaryContainer,
        modifier = Modifier.fillMaxSize(),
    ) {
        Box(contentAlignment = Alignment.Center) {
            Text(
                text = text,
                style = MaterialTheme.typography.labelLarge,
                fontWeight = FontWeight.Bold,
                maxLines = 1,
                overflow = TextOverflow.Clip,
                modifier = Modifier.padding(horizontal = 4.dp),
            )
        }
    }
}

/** Petits mots ignorés dans les initiales. */
private val SMALL_WORDS = setOf(
    "de", "du", "des", "la", "le", "les", "l", "d", "et", "à", "a", "au", "aux", "en",
    "of", "the", "and",
)

/** Au plus 5 caractères, pour tenir dans la pastille (à revoir après des tests). */
private const val MAX_INITIALS = 5

/**
 * Les initiales d'un nom : la première lettre de chaque mot, sans les petits
 * mots (« de », « et »…). Les sigles et nombres courts (« XY », « EX », « 151 »)
 * sont gardés en entier. Exemples : « Destinées de Paldea » → « DP »,
 * « L'Éveil des Légendes » → « ÉL », « Écarlate et Violet – 151 » → « ÉV151 ».
 */
internal fun initials(name: String): String {
    // Découpe aux espaces, tirets, apostrophes, « & » et ponctuation.
    val words = name.split(Regex("[\\s\\-–—&'’:.,()/]+")).filter { it.isNotBlank() }
    val result = StringBuilder()
    for (word in words) {
        if (word.lowercase() in SMALL_WORDS) continue
        val isAcronym = word.length <= 3 && word.all { it.isUpperCase() || it.isDigit() }
        val part = if (isAcronym) word else word.first().uppercase()
        if (result.length + part.length > MAX_INITIALS) break
        result.append(part)
    }
    return result.toString().ifEmpty { name.take(2).uppercase() }
}
