package io.github.tomuius.cartilou.data.catalogue

import android.util.Log
import io.github.jan.supabase.postgrest.from
import io.github.jan.supabase.postgrest.query.Columns
import io.github.jan.supabase.postgrest.query.Order
import io.github.tomuius.cartilou.data.supabase.Supabase
import io.github.tomuius.cartilou.data.supabase.withFrenchErrors
import io.github.tomuius.cartilou.data.tcgdex.Card
import io.github.tomuius.cartilou.data.tcgdex.CardBrief
import io.github.tomuius.cartilou.data.tcgdex.CardCount
import io.github.tomuius.cartilou.data.tcgdex.CardSet
import io.github.tomuius.cartilou.data.tcgdex.CardSetBrief
import io.github.tomuius.cartilou.data.tcgdex.CardVariants
import io.github.tomuius.cartilou.data.tcgdex.SerieBrief
import kotlinx.coroutines.CancellationException
import kotlinx.serialization.SerialName
import kotlinx.serialization.Serializable

// Le catalogue maison (décisions du 29/11/2026) : les extensions et cartes que
// TCGdex n'a pas, rangées dans Supabase (tables « extensions_maison » et
// « cartes_maison », fichiers supabase/migrations/20261129190000_catalogue_maison.sql
// et 20261129200000_catalogue_maison_sans_connexion.sql).
// Lisibles même sans connexion, comme le catalogue TCGdex ; leurs images sont
// dans un espace de stockage public, « catalogue-maison ».
// Elles sont transformées ici en objets de TCGdex (CardSet, Card…), pour que
// les écrans les affichent sans faire de différence.

/** Une ligne de la vue « extensions_maison_resume » (une extension et son nombre de cartes). */
@Serializable
internal data class ExtensionMaisonRow(
    val id: String,
    val bloc: String,
    val apres: String? = null,
    val nom: String,
    @SerialName("date_sortie") val dateSortie: String? = null,
    @SerialName("total_imprime") val totalImprime: Int? = null,
    val langue: String = "fr",
    val logo: String? = null,
    @SerialName("nombre_cartes") val nombreCartes: Int = 0,
)

/** Une ligne de la table « cartes_maison ». */
@Serializable
internal data class CarteMaisonRow(
    val id: String,
    @SerialName("extension_id") val extensionId: String,
    val numero: String,
    val nom: String,
    val image: String? = null,
    val rarete: String? = null,
    val categorie: String? = null,
    val illustrateur: String? = null,
    @SerialName("version_normale") val versionNormale: Boolean = false,
    @SerialName("version_reverse") val versionReverse: Boolean = false,
    @SerialName("version_holo") val versionHolo: Boolean = false,
    @SerialName("version_premiere_edition") val versionPremiereEdition: Boolean = false,
    val note: String? = null,
)

/**
 * Une extension maison, prête à ranger dans un bloc (voir Catalogue).
 * [brief] : l'extension sous la forme d'une extension TCGdex.
 */
class MaisonExtension(
    val brief: CardSetBrief,
    val bloc: String,
    val apres: String?,
    val releaseDate: String?,
    val english: Boolean,
)

object Maison {

    /** Le début de tous les identifiants maison (décision du 29/11/2026). */
    const val PREFIX = "cl-"

    /** L'espace de stockage (public) des images. */
    private const val BUCKET = "catalogue-maison"

    /** L'adresse publique des fichiers de cet espace (documentation de Supabase Storage). */
    private val storagePrefix = "${Supabase.URL}/storage/v1/object/public/$BUCKET/"

    private val extensionColumns = Columns.list(
        "id", "bloc", "apres", "nom", "date_sortie", "total_imprime", "langue", "logo", "nombre_cartes",
    )
    private val cardColumns = Columns.list(
        "id", "extension_id", "numero", "nom", "image", "rarete", "categorie", "illustrateur",
        "version_normale", "version_reverse", "version_holo", "version_premiere_edition", "note",
    )

    /** Dernière liste lue (secours sans réseau). */
    private var lastExtensions: List<MaisonExtension> = emptyList()

    /** Vrai si [setId] est une extension maison. */
    fun isMaisonSet(setId: String): Boolean = setId.startsWith(PREFIX)

    /** Vrai si l'extension maison est en anglais (« langue » = « en ») ; d'après la dernière liste lue. */
    fun isEnglish(setId: String): Boolean = lastExtensions.any { it.brief.id == setId && it.english }

    /**
     * Les extensions maison, relues à chaque appel (une petite requête), pour
     * qu'une extension ajoutée dans Supabase apparaisse sans relancer l'appli.
     * Lisibles connecté ou non (décision du 29/11/2026). En cas d'échec (pas
     * de réseau…), la dernière liste lue : le catalogue de TCGdex reste
     * ainsi affiché.
     */
    suspend fun extensions(): List<MaisonExtension> =
        try {
            val rows = Supabase.client.from("extensions_maison_resume")
                .select(extensionColumns)
                .decodeList<ExtensionMaisonRow>()
            rows.map { it.toMaisonExtension() }.also { lastExtensions = it }
        } catch (e: CancellationException) {
            throw e
        } catch (e: Exception) {
            Log.w("Cartilou", "Catalogue maison non lu : $e")
            lastExtensions
        }

    /** Une extension maison et ses cartes, dans l'ordre de la colonne « ordre ». */
    suspend fun set(setId: String): CardSet = withFrenchErrors {
        val extension = extensionRow(setId)
        val cards = Supabase.client.from("cartes_maison").select(cardColumns) {
            filter { eq("extension_id", setId) }
            order("ordre", Order.ASCENDING)
        }.decodeList<CarteMaisonRow>()
        CardSet(
            id = extension.id,
            name = extension.nom,
            logo = extension.logo?.let { imageUrl(it) },
            symbol = null,
            releaseDate = extension.dateSortie,
            serie = SerieBrief(id = extension.bloc, name = extension.bloc),
            cardCount = extension.cardCount(),
            cards = cards.map { CardBrief(it.id, it.numero, it.nom, it.image?.let { imageUrl(it) }) },
        )
    }

    /** La fiche d'une carte maison. */
    suspend fun card(cardId: String): Card = withFrenchErrors {
        val row = Supabase.client.from("cartes_maison").select(cardColumns) {
            filter { eq("id", cardId) }
        }.decodeSingle<CarteMaisonRow>()
        val extension = extensionRow(row.extensionId)
        Card(
            id = row.id,
            localId = row.numero,
            name = row.nom,
            image = row.image?.let { imageUrl(it) },
            category = row.categorie,
            illustrator = row.illustrateur,
            rarity = row.rarete,
            set = extension.toBrief(),
            variants = CardVariants(
                normal = row.versionNormale,
                reverse = row.versionReverse,
                holo = row.versionHolo,
                firstEdition = row.versionPremiereEdition,
            ),
            note = row.note,
        )
    }

    /** L'adresse publique d'une image, d'après son chemin (« cl-calendrier2024/3.webp »). */
    private fun imageUrl(path: String): String = storagePrefix + path

    /**
     * L'adresse du logo d'une extension, TCGdex ou maison, déposé dans le
     * dossier « logos » de l'espace de stockage : « logos/<identifiant>.png »
     * (décision du 30/11/2026). Le fichier peut ne pas exister : l'image
     * suivante est alors essayée (voir SetLogo).
     */
    fun logoUrl(setId: String): String = imageUrl("logos/$setId.png")

    private suspend fun extensionRow(setId: String): ExtensionMaisonRow =
        Supabase.client.from("extensions_maison_resume").select(extensionColumns) {
            filter { eq("id", setId) }
        }.decodeSingle<ExtensionMaisonRow>()

    /** Nombre de cartes : toutes celles saisies (« total ») et le total imprimé, s'il existe (« official »). */
    private fun ExtensionMaisonRow.cardCount() = CardCount(total = nombreCartes, official = totalImprime)

    private fun ExtensionMaisonRow.toBrief() =
        CardSetBrief(id = id, name = nom, logo = logo?.let { imageUrl(it) }, symbol = null, cardCount = cardCount())

    private fun ExtensionMaisonRow.toMaisonExtension() = MaisonExtension(
        brief = toBrief(),
        bloc = bloc,
        apres = apres,
        releaseDate = dateSortie,
        english = langue == "en",
    )
}
