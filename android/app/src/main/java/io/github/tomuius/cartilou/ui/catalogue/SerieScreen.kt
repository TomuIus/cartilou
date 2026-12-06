package io.github.tomuius.cartilou.ui.catalogue

import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.material3.HorizontalDivider
import androidx.compose.material3.ListItem
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.ui.Modifier
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import androidx.lifecycle.viewmodel.compose.viewModel
import io.github.tomuius.cartilou.data.catalogue.Catalogue
import io.github.tomuius.cartilou.data.tcgdex.CardSetBrief
import io.github.tomuius.cartilou.ui.common.CartilouTopBar
import io.github.tomuius.cartilou.ui.common.LoadStateContent
import io.github.tomuius.cartilou.ui.common.LoadViewModel
import io.github.tomuius.cartilou.ui.common.SetLogo
import io.github.tomuius.cartilou.ui.common.SetSymbol
import io.github.tomuius.cartilou.ui.common.setSubtitle

/**
 * Charge les extensions d'une série (un bloc du classement, voir
 * data/catalogue/Classement.kt), les plus récentes en haut.
 */
class SerieViewModel(serieId: String) :
    LoadViewModel<List<CardSetBrief>>({ Catalogue.block(serieId).sets })

/**
 * Deuxième écran : les extensions d'une série. Un appui ouvre l'extension.
 * [serieId] : l'identifiant du bloc (« sv », « wizards »…).
 */
@Composable
fun SerieScreen(
    serieId: String,
    serieName: String,
    onBack: () -> Unit,
    onOpenSet: (CardSetBrief) -> Unit,
) {
    // Le ViewModel reçoit l'identifiant de la série à charger.
    val viewModel = viewModel { SerieViewModel(serieId) }
    val state by viewModel.state.collectAsStateWithLifecycle()

    Scaffold(topBar = { CartilouTopBar(serieName, onBack = onBack) }) { innerPadding ->
        LoadStateContent(state, onRetry = viewModel::reload, modifier = Modifier.padding(innerPadding)) { sets ->
            LazyColumn {
                items(sets, key = { it.id }) { set ->
                    // Nombre de cartes (si TCGdex le donne) et « en anglais » s'il y a lieu.
                    val subtitle = setSubtitle(set.id, cardCountText(set))
                    ListItem(
                        headlineContent = { Text(set.name) },
                        // Deuxième ligne seulement s'il y a quelque chose à écrire.
                        supportingContent = subtitle?.let { text -> @Composable { Text(text) } },
                        leadingContent = { SetLogo(set) },
                        // Symbole imprimé en bas à droite des cartes, comme dans le
                        // choix du scan (demande de l'utilisateur, 06/12/2026).
                        trailingContent = { SetSymbol(set) },
                        modifier = Modifier.clickable { onOpenSet(set) },
                    )
                    HorizontalDivider()
                }
            }
        }
    }
}

/**
 * Le nombre de cartes à afficher, par exemple « 198 cartes (+ 60 secrètes) ».
 * Avec des sous-collections rangées à la fin de l'extension (MERGED_SETS dans
 * Classement.kt), leurs cartes en plus : « 68 cartes (+ 1 secrète, + 94
 * Coffre Étincelant) ». Sans total imprimé (extension maison comme un
 * calendrier, ou total « 0 » chez TCGdex comme MEP Black Star Promos), le
 * nombre de cartes. Renvoie null si l'on ne connaît ni l'un ni l'autre.
 */
private fun cardCountText(set: CardSetBrief): String? {
    val count = set.cardCount
    val subs = Catalogue.mergedSubs(set.id)
    // Le total de TCGdex compte les sous-collections (voir Catalogue.loadLayout) : on les retire.
    val ownTotal = count?.total?.let { total -> total - subs.sumOf { it.cardCount?.total ?: 0 } }
    val official = count?.official?.takeIf { it > 0 } ?: ownTotal ?: return null
    val secret = (ownTotal ?: official) - official
    val extras = buildList {
        if (secret > 0) add("+ $secret " + if (secret > 1) "secrètes" else "secrète")
        for (sub in subs) sub.cardCount?.total?.let { add("+ $it ${shortName(sub.name, set.name)}") }
    }
    val main = "$official " + if (official > 1) "cartes" else "carte"
    return if (extras.isEmpty()) main else "$main (${extras.joinToString(", ")})"
}

/**
 * Le nom d'une sous-collection sans celui de son extension parente :
 * « Destinées Occultes Coffre Étincelant » → « Coffre Étincelant »,
 * « Collection Classique 30ᵉ Anniversaire » → « Collection Classique ».
 */
private fun shortName(sub: String, parent: String): String =
    sub.removePrefix(parent).removeSuffix(parent).trim(' ', ':', '-', '–', '—').ifEmpty { sub }
