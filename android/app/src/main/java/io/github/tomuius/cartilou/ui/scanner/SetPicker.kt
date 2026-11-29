package io.github.tomuius.cartilou.ui.scanner

import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.material3.HorizontalDivider
import androidx.compose.material3.ListItem
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.Surface
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.runtime.setValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp
import androidx.compose.ui.window.Dialog
import androidx.compose.ui.window.DialogProperties
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import androidx.lifecycle.viewmodel.compose.viewModel
import io.github.tomuius.cartilou.data.catalogue.Block
import io.github.tomuius.cartilou.data.catalogue.Catalogue
import io.github.tomuius.cartilou.data.tcgdex.CardSetBrief
import io.github.tomuius.cartilou.ui.common.CartilouTopBar
import io.github.tomuius.cartilou.ui.common.LoadStateContent
import io.github.tomuius.cartilou.ui.common.LoadViewModel
import io.github.tomuius.cartilou.ui.common.SetLogo
import io.github.tomuius.cartilou.ui.common.setSubtitle
import java.text.Normalizer

// Le choix de l'extension à scanner (décisions du 28/11/2026 : seulement dans
// l'extension choisie, option A ; choix dans l'onglet Scanner, option A).

/**
 * Charge les séries et leurs extensions, rangées comme dans le Catalogue
 * (voir data/catalogue/Classement.kt) : déjà en mémoire si le Catalogue a été
 * ouvert, sinon lues comme pour le Catalogue.
 */
class SetPickerViewModel : LoadViewModel<List<Block>>({ Catalogue.blocks() })

/**
 * La fenêtre de choix, en plein écran : un champ de recherche, « Toutes les
 * extensions », puis les extensions rangées par série. [onPick] reçoit
 * l'extension choisie, ou null pour toutes.
 */
@Composable
fun SetPickerDialog(onPick: (CardSetBrief?) -> Unit, onDismiss: () -> Unit) {
    val viewModel = viewModel { SetPickerViewModel() }
    val state by viewModel.state.collectAsStateWithLifecycle()
    var query by rememberSaveable { mutableStateOf("") }

    Dialog(
        onDismissRequest = onDismiss,
        // Toute la largeur de l'écran, et non une petite fenêtre au centre.
        properties = DialogProperties(usePlatformDefaultWidth = false),
    ) {
        Surface(modifier = Modifier.fillMaxSize()) {
            Column {
                CartilouTopBar("Extension à scanner", onBack = onDismiss)
                OutlinedTextField(
                    value = query,
                    onValueChange = { query = it },
                    label = { Text("Rechercher une extension ou une série") },
                    singleLine = true,
                    modifier = Modifier
                        .fillMaxWidth()
                        .padding(horizontal = 16.dp, vertical = 8.dp),
                )
                LoadStateContent(state, onRetry = viewModel::reload) { series ->
                    val shown = remember(series, query) { filterSeries(series, query) }
                    LazyColumn {
                        if (query.isBlank()) {
                            item(key = "toutes") {
                                ListItem(
                                    headlineContent = { Text("Toutes les extensions") },
                                    supportingContent = { Text("Pour un paquet de cartes mélangées") },
                                    modifier = Modifier.clickable { onPick(null) },
                                )
                                HorizontalDivider()
                            }
                        }
                        shown.forEach { group ->
                            item(key = "serie-${group.id}") {
                                Text(
                                    text = group.name,
                                    style = MaterialTheme.typography.titleSmall,
                                    color = MaterialTheme.colorScheme.primary,
                                    modifier = Modifier.padding(start = 16.dp, top = 16.dp, bottom = 4.dp),
                                )
                            }
                            items(group.sets, key = { "set-${group.id}-${it.id}" }) { set ->
                                val subtitle = setSubtitle(set.id, set.cardCount?.official?.let { "$it cartes" })
                                ListItem(
                                    headlineContent = { Text(set.name) },
                                    supportingContent = subtitle?.let { text -> @Composable { Text(text) } },
                                    leadingContent = { SetLogo(set) },
                                    modifier = Modifier.clickable { onPick(set) },
                                )
                                HorizontalDivider()
                            }
                        }
                        if (shown.isEmpty()) {
                            item(key = "aucune") {
                                Text(
                                    "Aucune extension ne correspond à « $query ».",
                                    modifier = Modifier.padding(16.dp),
                                )
                            }
                        }
                    }
                }
            }
        }
    }
}

/**
 * Les séries et extensions dont le nom contient [query] (sans tenir compte des
 * accents ni des majuscules). Si c'est le nom de la série qui correspond, on
 * garde toutes ses extensions.
 */
private fun filterSeries(series: List<Block>, query: String): List<Block> {
    val wanted = simplified(query.trim())
    if (wanted.isEmpty()) return series
    return series.mapNotNull { group ->
        if (simplified(group.name).contains(wanted)) {
            group
        } else {
            val sets = group.sets.filter { simplified(it.name).contains(wanted) }
            if (sets.isEmpty()) null else group.copy(sets = sets)
        }
    }
}

/** Minuscules, sans accents : « Écarlate » → « ecarlate ». */
private fun simplified(value: String): String =
    Normalizer.normalize(value, Normalizer.Form.NFD).replace(Regex("""\p{Mn}+"""), "").lowercase()
