package io.github.tomuius.cartilou.ui.common

import androidx.lifecycle.viewModelScope
import io.github.tomuius.cartilou.data.catalogue.Block
import io.github.tomuius.cartilou.data.catalogue.Catalogue
import io.github.tomuius.cartilou.data.supabase.Account
import kotlinx.coroutines.flow.distinctUntilChanged
import kotlinx.coroutines.flow.drop
import kotlinx.coroutines.flow.map
import kotlinx.coroutines.launch

/**
 * Charge la liste des séries (les blocs du classement, voir data/catalogue),
 * et la recharge quand on se connecte, se déconnecte ou change de compte
 * (utile depuis l'ajout du catalogue maison, d'abord réservé aux comptes
 * connectés ; gardé pour que la liste suive toujours le compte). Sert à la
 * liste des séries du Catalogue, à celle de Ma collection et au choix de
 * l'extension à scanner.
 *
 * « open » : les ViewModels de ces écrans en héritent.
 */
open class BlocksViewModel : LoadViewModel<List<Block>>({ Catalogue.blocks() }) {

    init {
        viewModelScope.launch {
            Account.state
                .map { Account.currentUserId() }
                .distinctUntilChanged()
                // La première valeur est le compte au moment du chargement : déjà pris en compte.
                .drop(1)
                .collect { reload() }
        }
    }
}
