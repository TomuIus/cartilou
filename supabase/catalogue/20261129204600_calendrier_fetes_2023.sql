-- =====================================================================
-- Catalogue maison — Calendrier des fêtes 2023 (8 cartes promo).
--
-- À exécuter UNE SEULE FOIS dans l'éditeur SQL de Supabase, après la
-- migration 20261129190000_catalogue_maison.sql.
--
-- Sources :
-- - Poképédia, « Calendrier des fêtes JCC (2023) »
--   (https://www.pokepedia.fr/Calendrier_des_f%C3%AAtes_JCC_(2023)) : liste
--   des cartes, extension et numéro d'origine, date de sortie en France
--   (01/09/2023, d'après la page), finition holographique Cosmo de cinq
--   cartes, flocon sur les rééditions ;
-- - TCGdex, cartes d'origine (swsh7-41, swsh7-40, swsh12-033, swsh12-049,
--   swsh7-43, swsh11-051, swsh8-84, swsh10-125) : catégorie et
--   illustrateur, repris pour les rééditions.
-- Lu le 29/11/2026.
--
-- Choix de Cartilou (comme le calendrier 2024, décision du 29/11/2026) :
-- ces rééditions gardent le numéro de leur extension d'origine ; elles sont
-- numérotées ici de 1 à 8, dans l'ordre de Poképédia, et le numéro imprimé
-- est dans la note. Noms écrits comme Poképédia (« Givrali-VMAX »).
-- Rareté : non indiquée par Poképédia pour le calendrier, laissée vide.
-- Version holo : indiquée par Poképédia (« holographique Cosmo ») pour cinq
-- cartes ; supposée pour les trois cartes V et VMAX, holo comme leurs
-- originales (non vérifié pour le calendrier).
-- Images : pas encore déposées (colonne « image » vide).
--
-- Licence de ces données : CC BY-NC-SA 3.0 (voir supabase/catalogue/LISEZMOI.md).
-- =====================================================================

insert into cartilou.extensions_maison
  (id, bloc, apres, nom, date_sortie, total_imprime, langue, sources, note)
values (
  'cl-calendrier2023',
  'divers',
  null,
  'Calendrier des fêtes 2023',
  '2023-09-01',
  null,
  'fr',
  'Poképédia, « Calendrier des fêtes JCC (2023) » (CC BY-NC-SA 3.0) ; TCGdex, cartes d''origine (illustrateurs)',
  'Calendrier de l''Avent du JCC : 8 cartes promo, rééditions marquées d''un flocon.'
);

insert into cartilou.cartes_maison
  (id, extension_id, numero, ordre, nom, categorie, illustrateur, version_holo, note)
values
  ('cl-calendrier2023-1', 'cl-calendrier2023', '1', 1, 'Givrali-VMAX',     'Pokémon', 'PLANETA Tsuji',      true,
   'Réédition d''Évolution Céleste 041/203, avec un flocon.'),
  ('cl-calendrier2023-2', 'cl-calendrier2023', '2', 2, 'Givrali-V',        'Pokémon', '5ban Graphics',      true,
   'Réédition d''Évolution Céleste 040/203, avec un flocon.'),
  ('cl-calendrier2023-3', 'cl-calendrier2023', '3', 3, 'Goupix d''Alola-V', 'Pokémon', 'Ryota Murayama',     true,
   'Réédition de Tempête Argentée 033/195, avec un flocon.'),
  ('cl-calendrier2023-4', 'cl-calendrier2023', '4', 4, 'Pikachu',          'Pokémon', 'Souichirou Gunjima', true,
   'Réédition de Tempête Argentée 049/195, avec un flocon. Holographique Cosmo.'),
  ('cl-calendrier2023-5', 'cl-calendrier2023', '5', 5, 'Hexagel',          'Pokémon', 'Kagemaru Himeno',    true,
   'Réédition d''Évolution Céleste 043/203, avec un flocon. Holographique Cosmo.'),
  ('cl-calendrier2023-6', 'cl-calendrier2023', '6', 6, 'Blizzeval',        'Pokémon', 'Jiro Sasumo',        true,
   'Réédition d''Origine Perdue 051/196, avec un flocon. Holographique Cosmo.'),
  ('cl-calendrier2023-7', 'cl-calendrier2023', '7', 7, 'Frissonille',      'Pokémon', 'Yuka Morii',         true,
   'Réédition de Poing de Fusion 084/264, avec un flocon. Holographique Cosmo.'),
  ('cl-calendrier2023-8', 'cl-calendrier2023', '8', 8, 'Cerfrousse',       'Pokémon', 'Teeziro',            true,
   'Réédition d''Astres Radieux 125/189, avec un flocon. Holographique Cosmo.');
