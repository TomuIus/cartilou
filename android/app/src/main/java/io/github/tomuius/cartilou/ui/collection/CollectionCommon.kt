package io.github.tomuius.cartilou.ui.collection

import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.ColumnScope
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.material3.LinearProgressIndicator
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import io.github.tomuius.cartilou.data.catalogue.Block
import io.github.tomuius.cartilou.data.supabase.OwnedCard

// Petits morceaux communs aux écrans de Ma collection.

/** Nombre de cartes différentes (toutes versions confondues) par série ou par extension. */
internal fun distinctCardCounts(owned: List<OwnedCard>, groupKey: (OwnedCard) -> String): Map<String, Int> =
    owned.groupBy(groupKey).mapValues { (_, lines) -> lines.distinctBy { it.cardId }.size }

/** « 1 carte », « 12 cartes ». */
internal fun cardsText(count: Int): String = if (count == 1) "1 carte" else "$count cartes"

/**
 * L'avancement d'une extension ou d'une série : « 12 / 201 cartes · 5 % »,
 * secrètes comprises dans le total (décision du 26/11/2026), avec le
 * pourcentage (décision du 30/11/2026) ; « 12 cartes » si le total n'est pas
 * connu.
 */
internal fun progressText(owned: Int, total: Int?): String = when {
    total == null -> cardsText(owned)
    total > 0 -> "$owned / $total cartes · ${percent(owned, total)}\u00A0%"
    else -> "$owned / $total cartes"
}

/**
 * Le pourcentage, arrondi à l'inférieur : « 100 % » seulement pour une
 * extension complète (199 / 201 donne 99 %, pas 100 %).
 */
internal fun percent(owned: Int, total: Int): Int = owned.coerceIn(0, total) * 100 / total

/**
 * Le total des cartes d'une série (un bloc du classement) : la somme des
 * totaux de toutes ses extensions, commencées ou non, secrètes comprises ;
 * null si l'un d'eux manque (pas de barre, comme pour une extension).
 */
internal fun blockTotal(block: Block): Int? {
    var total = 0
    for (set in block.sets) total += set.cardCount?.total ?: return null
    return total
}

/**
 * L'avancement sous le nom d'une série ou d'une extension (décision du
 * 30/11/2026) : le texte (« 12 / 201 cartes ») et, si le total est connu, une
 * barre de progression (cartes différentes possédées sur le total).
 */
@Composable
internal fun ProgressSupport(text: String, owned: Int, total: Int?) {
    Column(verticalArrangement = Arrangement.spacedBy(6.dp)) {
        Text(text)
        if (total != null && total > 0) {
            // Barre d'un seul tenant : sans l'espace entre la partie remplie et
            // le reste, ni le point de fin de Material 3, qui faisait apparaître
            // un petit trait rose près de 100 % (remarque de l'utilisateur,
            // déjà faite sur Canapilou).
            LinearProgressIndicator(
                progress = { (owned.toFloat() / total).coerceIn(0f, 1f) },
                modifier = Modifier.fillMaxWidth(),
                gapSize = 0.dp,
                drawStopIndicator = {},
            )
        }
    }
}

/** Contenu centré dans l'écran (messages, roue de chargement). */
@Composable
internal fun CenteredContent(modifier: Modifier = Modifier, content: @Composable ColumnScope.() -> Unit) {
    Column(
        modifier = modifier
            .fillMaxSize()
            .padding(24.dp),
        verticalArrangement = Arrangement.spacedBy(16.dp, Alignment.CenterVertically),
        horizontalAlignment = Alignment.CenterHorizontally,
        content = content,
    )
}

/** Un message centré, en gris. */
@Composable
internal fun CenteredMessage(text: String, modifier: Modifier = Modifier) {
    CenteredContent(modifier) {
        Text(text, textAlign = TextAlign.Center, color = MaterialTheme.colorScheme.onSurfaceVariant)
    }
}

/** Affiché dans les écrans d'une série ou d'une extension si la collection n'est plus là (déconnexion). */
@Composable
internal fun CollectionUnavailable(modifier: Modifier = Modifier) {
    CenteredMessage("Collection indisponible : connectez-vous dans l'onglet Compte.", modifier)
}
