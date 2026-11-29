package io.github.tomuius.cartilou.ui.common

import io.github.tomuius.cartilou.data.catalogue.Catalogue

/**
 * La deuxième ligne d'une extension dans une liste : [text] (nombre de cartes,
 * avancement…), suivi de « en anglais » pour les extensions que TCGdex n'a
 * qu'en anglais et les extensions maison en anglais (décisions du 29/11/2026). Par exemple « 132 cartes · en
 * anglais », ou « En anglais » sans [text]. null s'il n'y a rien à afficher.
 */
fun setSubtitle(setId: String, text: String?): String? {
    val english = if (Catalogue.isEnglish(setId)) "en anglais" else null
    val parts = listOfNotNull(text, english)
    if (parts.isEmpty()) return null
    return parts.joinToString(" · ").replaceFirstChar { it.uppercase() }
}

/**
 * Le message d'une grille vide : TCGdex connaît l'extension mais n'en donne
 * aucune carte (« Cartes Jumbo », constaté le 29/11/2026 : 160 cartes
 * annoncées, aucune dans la liste). Décision du 29/11/2026 (option B) :
 * l'extension reste affichée, avec ce message au lieu d'un écran vide.
 */
const val EMPTY_SET_MESSAGE = "TCGdex ne propose pas encore les cartes de cette extension."
