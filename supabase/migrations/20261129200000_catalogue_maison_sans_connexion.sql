-- =====================================================================
-- Cartilou — le catalogue maison lisible sans connexion, images comprises
-- (décision du 29/11/2026, option A).
--
-- À exécuter UNE SEULE FOIS dans l'éditeur SQL de Supabase, APRÈS
-- 20261129190000_catalogue_maison.sql.
--
-- Conséquence : la clé publique de l'appli étant dans le dépôt public,
-- n'importe qui peut lire le catalogue maison par l'API, et télécharger
-- ses images par leur adresse. La collection (cartes_possedees) et la
-- liste des administrateurs restent fermées aux visiteurs, et seuls les
-- administrateurs peuvent toujours modifier le catalogue.
--
-- Licence : AGPL-3.0 (voir le fichier LICENSE à la racine du dépôt).
-- =====================================================================


-- 1. Les visiteurs non connectés (« anon ») peuvent lire les extensions
--    et les cartes maison (et la vue qui les compte), rien d'autre :
--    sans droit sur les autres tables du schéma, celles-ci leur restent
--    fermées.
grant usage on schema cartilou to anon;
grant select on cartilou.extensions_maison to anon;
grant select on cartilou.cartes_maison to anon;
grant select on cartilou.extensions_maison_resume to anon;

create policy "Visiteurs : voir les extensions maison"
  on cartilou.extensions_maison for select to anon
  using (true);

create policy "Visiteurs : voir les cartes maison"
  on cartilou.cartes_maison for select to anon
  using (true);


-- 2. L'espace de stockage des images devient public : chaque image se lit
--    par son adresse (…/storage/v1/object/public/catalogue-maison/…), sans
--    connexion. Le dépôt, le remplacement et la suppression restent
--    réservés aux administrateurs (règles de la migration précédente).
update storage.buckets set public = true where id = 'catalogue-maison';
