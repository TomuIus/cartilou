-- =====================================================================
-- Catalogue maison — Calendrier des fêtes 2025 (8 cartes promo).
--
-- À exécuter UNE SEULE FOIS dans l'éditeur SQL de Supabase, après la
-- migration 20261129190000_catalogue_maison.sql.
--
-- Sources :
-- - Poképédia, « Calendrier des fêtes JCC (2025) »
--   (https://www.pokepedia.fr/Calendrier_des_f%C3%AAtes_JCC_(2025)) : liste
--   des cartes, extension et numéro d'origine, date de sortie en France
--   (22/08/2025, d'après la page), finition holographique Cosmo de cinq
--   cartes, flocon sur les rééditions ;
-- - TCGdex, cartes d'origine (sv08.5-026, sv07-149, sv04-190, sv09-032,
--   sv08-047, sv03.5-025, sv03.5-133, sv02-046) : catégorie et
--   illustrateur, repris pour les rééditions.
-- Lu le 29/11/2026.
--
-- Choix de Cartilou (comme le calendrier 2024, décision du 29/11/2026) :
-- ces rééditions gardent le numéro de leur extension d'origine ; elles sont
-- numérotées ici de 1 à 8, dans l'ordre de Poképédia, et le numéro imprimé
-- est dans la note. Noms écrits comme Poképédia (« Givrali-ex »).
-- Rareté : non indiquée par Poképédia pour le calendrier, laissée vide.
-- Version holo : indiquée par Poképédia (« holographique Cosmo ») pour cinq
-- cartes ; supposée pour Givrali-ex, Crabominable et Sorboul, holo comme
-- leurs originales (une carte ex et deux « illustration rare » d'après
-- TCGdex ; non vérifié pour le calendrier). Numéros de Crabominable (149)
-- et Sorboul (190) repris de Poképédia.
-- Images : pas encore déposées (colonne « image » vide).
--
-- Licence de ces données : CC BY-NC-SA 3.0 (voir supabase/catalogue/LISEZMOI.md).
-- =====================================================================

insert into cartilou.extensions_maison
  (id, bloc, apres, nom, date_sortie, total_imprime, langue, sources, note)
values (
  'cl-calendrier2025',
  'divers',
  null,
  'Calendrier des fêtes 2025',
  '2025-08-22',
  null,
  'fr',
  'Poképédia, « Calendrier des fêtes JCC (2025) » (CC BY-NC-SA 3.0) ; TCGdex, cartes d''origine (illustrateurs)',
  'Calendrier de l''Avent du JCC : 8 cartes promo, rééditions marquées d''un flocon.'
);

insert into cartilou.cartes_maison
  (id, extension_id, numero, ordre, nom, categorie, illustrateur, version_holo, note)
values
  ('cl-calendrier2025-1', 'cl-calendrier2025', '1', 1, 'Givrali-ex',   'Pokémon', 'aky CG Works',    true,
   'Réédition d''Évolutions Prismatiques 026/131, avec un flocon.'),
  ('cl-calendrier2025-2', 'cl-calendrier2025', '2', 2, 'Crabominable', 'Pokémon', 'Mitsuhiro Arita', true,
   'Réédition de Couronne Stellaire 149/142, avec un flocon.'),
  ('cl-calendrier2025-3', 'cl-calendrier2025', '3', 3, 'Sorboul',      'Pokémon', 'Taiga Kayama',    true,
   'Réédition de Faille Paradoxe 190/182, avec un flocon.'),
  ('cl-calendrier2025-4', 'cl-calendrier2025', '4', 4, 'Artikodin',    'Pokémon', 'Takumi Wada',     true,
   'Réédition d''Aventures Ensemble 032/159, avec un flocon. Holographique Cosmo.'),
  ('cl-calendrier2025-5', 'cl-calendrier2025', '5', 5, 'Hexagel',      'Pokémon', 'sui',             true,
   'Réédition d''Étincelles Déferlantes 047/191, avec un flocon. Holographique Cosmo.'),
  ('cl-calendrier2025-6', 'cl-calendrier2025', '6', 6, 'Pikachu',      'Pokémon', 'Naoyo Kimura',    true,
   'Réédition de 151 025/165, avec un flocon. Holographique Cosmo.'),
  ('cl-calendrier2025-7', 'cl-calendrier2025', '7', 7, 'Évoli',        'Pokémon', 'Narumi Sato',     true,
   'Réédition de 151 133/165, avec un flocon. Holographique Cosmo.'),
  ('cl-calendrier2025-8', 'cl-calendrier2025', '8', 8, 'Cadoizo',      'Pokémon', 'miki kudo',       true,
   'Réédition d''Évolutions à Paldea 046/193, avec un flocon. Holographique Cosmo.');
