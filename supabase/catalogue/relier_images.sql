-- =====================================================================
-- Catalogue maison — relier les images déposées à leurs cartes.
--
-- À RÉEXÉCUTER dans l'éditeur SQL de Supabase après chaque dépôt d'images
-- (on peut l'exécuter autant de fois qu'on veut).
--
-- Règle de nommage des images, dans l'espace de stockage « catalogue-maison » :
-- un dossier par extension, à son identifiant, et dans ce dossier un fichier
-- par carte, à son numéro, au format jpg, jpeg, png ou webp. Par exemple :
--   cl-calendrier2024/1.jpg   (carte cl-calendrier2024-1)
--   cl-calendrier2024/2.png   (carte cl-calendrier2024-2)
--
-- Ce fichier cherche, pour chaque carte, une image qui suit cette règle, et
-- l'inscrit dans la colonne « image ». Une carte sans image correspondante
-- n'est pas modifiée. S'il y a deux images pour une même carte (1.jpg et
-- 1.png), la première par ordre alphabétique est retenue.
-- Il affiche ensuite, pour chaque extension, le nombre de cartes qui ont
-- une image.
--
-- Licence : AGPL-3.0 (voir le fichier LICENSE à la racine du dépôt) : c'est
-- un outil, pas une donnée du catalogue.
-- =====================================================================

update cartilou.cartes_maison as c
set image = trouvee.chemin
from (
  select distinct on (carte.id)
    carte.id as carte_id,
    fichier.name as chemin
  from cartilou.cartes_maison as carte
  join storage.objects as fichier
    on fichier.bucket_id = 'catalogue-maison'
   and lower(fichier.name) in (
         lower(carte.extension_id || '/' || carte.numero || '.jpg'),
         lower(carte.extension_id || '/' || carte.numero || '.jpeg'),
         lower(carte.extension_id || '/' || carte.numero || '.png'),
         lower(carte.extension_id || '/' || carte.numero || '.webp')
       )
  order by carte.id, fichier.name
) as trouvee
where c.id = trouvee.carte_id
  and c.image is distinct from trouvee.chemin;

select
  extension_id                           as extension,
  count(*)                               as cartes,
  count(image)                           as avec_image,
  count(*) - count(image)                as sans_image
from cartilou.cartes_maison
group by extension_id
order by extension_id;
