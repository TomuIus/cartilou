# Catalogue maison de Cartilou

Les extensions et les cartes que TCGdex ne propose pas (World Championship,
Divers, Mon Premier Combat, Jumbo…), à ajouter dans Supabase.

## Utilisation

1. Exécuter une seule fois les migrations
   `supabase/migrations/20261129190000_catalogue_maison.sql` (puis s'ajouter
   aux administrateurs, voir son en-tête) et
   `supabase/migrations/20261129200000_catalogue_maison_sans_connexion.sql`
   (catalogue maison et images lisibles sans connexion).
2. Exécuter les fichiers de ce dossier dans l'éditeur SQL de Supabase, dans
   l'ordre de leur nom (date et heure). Chaque fichier ajoute une extension
   (ou plusieurs, pour les World Championships) et ses cartes ; les fichiers
   « correction_… » modifient des cartes déjà ajoutées (à exécuter après le
   fichier qu'ils corrigent).
3. Déposer les images dans l'espace de stockage « catalogue-maison »
   (tableau de bord > Storage) : un dossier par extension, à son identifiant
   (« cl-calendrier2024 »), et dedans un fichier par carte, à son numéro
   (« 1.jpg », « 2.png »… ; jpg, jpeg, png ou webp). Puis exécuter
   `relier_images.sql` (à relancer après chaque dépôt), qui inscrit chaque
   image dans sa carte et affiche le nombre de cartes avec image. Pour
   remplacer une image, déposer le nouveau fichier sous le même nom puis
   relancer `relier_images.sql` : l'adresse de l'image change (numéro de
   version « ?v=… »), donc le téléphone et le cache de Supabase prennent la
   nouvelle.
4. Logos des extensions : un fichier « logos/<identifiant de l'extension>.png »
   dans le même espace de stockage (lu directement par l'appli, sans fichier
   SQL). Un logo remplacé peut rester affiché à l'ancienne tant que le cache
   de l'appli n'est pas vidé (paramètres Android de l'appli) et jusqu'à une
   heure dans le cache de Supabase.

Les images ne sont jamais ajoutées à ce dépôt public. L'espace de stockage
« catalogue-maison » est public : chaque image peut être lue par son adresse.
Gardez une copie des images hors de ce dépôt, rangée de la même façon (un
dossier par extension, un fichier par numéro) : d'après la documentation de
Supabase, les sauvegardes de la base ne contiennent pas les fichiers du
stockage. En cas de perte, il suffit de redéposer les dossiers et de relancer
`relier_images.sql`.

## Licence de ces données

Les données de ce dossier (noms, numéros, notes…) sont reprises de
**Poképédia** (https://www.pokepedia.fr) et, pour ce qui y manque, de
**Bulbapedia** (https://bulbapedia.bulbagarden.net), dont les textes sont
publiés sous licence Creative Commons BY-NC-SA (3.0 pour Poképédia, 2.5 pour
Bulbapedia). Certaines informations viennent aussi de **TCGdex**
(https://www.tcgdex.net), par exemple l'illustrateur d'une carte d'origine.

En conséquence, **les fichiers de ce dossier sont publiés sous licence
Creative Commons Attribution – Pas d'utilisation commerciale – Partage dans
les mêmes conditions 3.0** (CC BY-NC-SA 3.0,
https://creativecommons.org/licenses/by-nc-sa/3.0/fr/), et non sous
l'AGPL-3.0 du reste du dépôt. Chaque fichier indique ses sources, et chaque
extension les garde dans sa colonne « sources ».

Pokémon et les noms des Pokémon sont des marques de Nintendo, Creatures,
GAME FREAK et The Pokémon Company.
