-- =====================================================================
-- Catalogue maison — Calendrier des fêtes 2024 (8 cartes promo).
--
-- À exécuter UNE SEULE FOIS dans l'éditeur SQL de Supabase, après la
-- migration 20261129190000_catalogue_maison.sql.
--
-- Sources :
-- - Poképédia, « Calendrier des fêtes JCC (2024) »
--   (https://www.pokepedia.fr/Calendrier_des_f%C3%AAtes_JCC_(2024)) : liste
--   des cartes, extension et numéro d'origine, date de sortie en France
--   (23/08/2024, d'après la page), finition holographique Cosmo de cinq
--   cartes, flocon sur les rééditions ;
-- - TCGdex, cartes d'origine (sv02-061, sv02-063, sv03-042, sv06-062,
--   sv04-037, sv04-045, sv02-053, sv02-058) : catégorie et illustrateur,
--   repris pour les rééditions.
-- Lu le 29/11/2026.
--
-- Choix de Cartilou (décision du 29/11/2026) : ces rééditions gardent le
-- numéro de leur extension d'origine ; elles sont numérotées ici de 1 à 8,
-- dans l'ordre de Poképédia, et le numéro imprimé est dans la note.
-- Rareté : non indiquée par Poképédia pour le calendrier, laissée vide.
-- Version holo : indiquée par Poképédia (« holographique Cosmo ») pour cinq
-- cartes ; supposée pour les trois cartes « ex », holo comme leurs
-- originales (non vérifié pour le calendrier).
-- Images : pas encore déposées (colonne « image » vide).
--
-- Licence de ces données : CC BY-NC-SA 3.0 (voir supabase/catalogue/LISEZMOI.md).
-- =====================================================================

insert into cartilou.extensions_maison
  (id, bloc, apres, nom, date_sortie, total_imprime, langue, sources, note)
values (
  'cl-calendrier2024',
  'divers',
  null,
  'Calendrier des fêtes 2024',
  '2024-08-23',
  null,
  'fr',
  'Poképédia, « Calendrier des fêtes JCC (2024) » (CC BY-NC-SA 3.0) ; TCGdex, cartes d''origine (illustrateurs)',
  'Calendrier de l''Avent du JCC : 8 cartes promo, rééditions marquées d''un flocon.'
);

insert into cartilou.cartes_maison
  (id, extension_id, numero, ordre, nom, categorie, illustrateur, version_holo, note)
values
  ('cl-calendrier2024-1', 'cl-calendrier2024', '1', 1, 'Baojian-ex',    'Pokémon', 'aky CG Works',  true,
   'Réédition d''Évolutions à Paldea 061/193, avec un flocon.'),
  ('cl-calendrier2024-2', 'cl-calendrier2024', '2', 2, 'Pikachu-ex',    'Pokémon', 'N-DESIGN Inc.', true,
   'Réédition d''Évolutions à Paldea 063/193, avec un flocon.'),
  ('cl-calendrier2024-3', 'cl-calendrier2024', '3', 3, 'Bekaglaçon-ex', 'Pokémon', '5ban Graphics', true,
   'Réédition de Flammes Obsidiennes 042/197, avec un flocon.'),
  ('cl-calendrier2024-4', 'cl-calendrier2024', '4', 4, 'Hotte-de-Fer',  'Pokémon', 'nagimiso',      true,
   'Réédition de Mascarade Crépusculaire 062/167, avec un flocon. Holographique Cosmo.'),
  ('cl-calendrier2024-5', 'cl-calendrier2024', '5', 5, 'Stalgamin',     'Pokémon', 'satoma',        true,
   'Réédition de Faille Paradoxe 037/182, avec un flocon. Holographique Cosmo.'),
  ('cl-calendrier2024-6', 'cl-calendrier2024', '6', 6, 'Sorbouboul',    'Pokémon', 'Nelnal',        true,
   'Réédition de Faille Paradoxe 045/182, avec un flocon. Holographique Cosmo.'),
  ('cl-calendrier2024-7', 'cl-calendrier2024', '7', 7, 'Piétacé',       'Pokémon', 'Sekio',         true,
   'Réédition d''Évolutions à Paldea 053/193, avec un flocon. Holographique Cosmo.'),
  ('cl-calendrier2024-8', 'cl-calendrier2024', '8', 8, 'Frigodo',       'Pokémon', 'AKIRA EGAWA',   true,
   'Réédition d''Évolutions à Paldea 058/193, avec un flocon. Holographique Cosmo.');
