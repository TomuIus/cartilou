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
import io.github.tomuius.cartilou.data.catalogue.Block
import io.github.tomuius.cartilou.data.catalogue.Catalogue
import io.github.tomuius.cartilou.ui.common.BlockLogo
import io.github.tomuius.cartilou.ui.common.CartilouLogoTopBar
import io.github.tomuius.cartilou.ui.common.LoadStateContent
import io.github.tomuius.cartilou.ui.common.LoadViewModel

/**
 * Charge la liste des séries, telle que Cartilou les range (voir
 * data/catalogue/Classement.kt) : les séries de TCGdex, les plus récentes en
 * haut, puis Wizards et les blocs du bas. Les séries masquées et les blocs
 * vides n'y sont pas.
 */
class SeriesViewModel : LoadViewModel<List<Block>>({ Catalogue.blocks() })

/**
 * Premier écran : la liste des séries. Un appui ouvre la série (le choix entre
 * la liste de ses extensions et, s'il n'y en a qu'une, ses cartes, se fait dans
 * CartilouNavigation.kt).
 */
@Composable
fun SeriesScreen(onOpenBlock: (Block) -> Unit) {
    // viewModel { … } : crée le ViewModel la première fois, puis le réutilise
    // tant que l'écran reste dans l'historique de navigation.
    val viewModel = viewModel { SeriesViewModel() }
    // Observe l'état : l'écran se redessine à chaque changement.
    val state by viewModel.state.collectAsStateWithLifecycle()

    Scaffold(topBar = { CartilouLogoTopBar() }) { innerPadding ->
        LoadStateContent(state, onRetry = viewModel::reload, modifier = Modifier.padding(innerPadding)) { blocks ->
            // LazyColumn : liste qui ne dessine que les lignes visibles à l'écran.
            LazyColumn {
                items(blocks, key = { it.id }) { block ->
                    ListItem(
                        headlineContent = { Text(block.name) },
                        leadingContent = { BlockLogo(block) },
                        modifier = Modifier.clickable { onOpenBlock(block) },
                    )
                    HorizontalDivider()
                }
            }
        }
    }
}
