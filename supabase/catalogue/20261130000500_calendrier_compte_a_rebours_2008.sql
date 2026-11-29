-- =====================================================================
-- Catalogue maison — Calendrier Compte à Rebours (2008, 24 cartes promo).
-- Chez PokéCardex : « Calendrier Pokémon 2009 ».
--
-- À exécuter UNE SEULE FOIS dans l'éditeur SQL de Supabase, après la
-- migration 20261129190000_catalogue_maison.sql.
--
-- Sources (lues le 29/11/2026) :
-- - Poképédia, « Calendrier Compte à Rebours »
--   (https://www.pokepedia.fr/Calendrier_Compte_%C3%A0_Rebours) : nom anglais
--   « Pokémon Countdown Calendar », sorti en France en novembre 2008 (pour
--   Noël 2008), 24 cartes : Pikachu (Promo DP DP16) et 23 rééditions de la
--   série Diamant & Perle avec un flocon ; liste, extensions et numéros ;
-- - Bulbapedia, « Pokémon Countdown Calendar (TCG) » : la carte Pikachu est
--   holographique (carte du 24 décembre) ; flocon doré sur les 23 autres et
--   argenté sur le Pikachu (Poképédia parle d'un flocon argenté sur les
--   rééditions : écart non tranché, la note dit seulement « un flocon ») ;
-- - TCGdex, cartes d'origine (dpp-DP16, dp1 à dp5) : illustrateurs.
--
-- Choix de Cartilou (comme les autres calendriers) : numérotées de 1 à 24
-- dans l'ordre de Poképédia, numéro imprimé dans la note.
-- Date : « novembre 2008 » d'après Poképédia, jour inconnu ; le 1er novembre
-- est mis par convention (la colonne demande un jour), pour ranger ce
-- calendrier entre Premier Défi (2006) et Holiday Calendar 2022.
-- Versions : holo pour le Pikachu (Bulbapedia), normale pour les autres
-- (déduit de Bulbapedia, qui ne signale de brillance que pour le Pikachu).
-- Rareté laissée vide. Images : pas encore déposées.
--
-- Licence de ces données : CC BY-NC-SA 3.0 (voir supabase/catalogue/LISEZMOI.md).
-- =====================================================================

insert into cartilou.extensions_maison
  (id, bloc, apres, nom, date_sortie, total_imprime, langue, sources, note)
values (
  'cl-calendrier2008',
  'divers',
  null,
  'Calendrier Compte à Rebours (2008)',
  '2008-11-01',
  null,
  'fr',
  'Poképédia, « Calendrier Compte à Rebours » (CC BY-NC-SA 3.0) ; Bulbapedia, « Pokémon Countdown Calendar (TCG) » (CC BY-NC-SA 2.5) ; TCGdex, cartes d''origine (illustrateurs)',
  'Calendrier de l''Avent du JCC pour Noël 2008 : 24 cartes promo marquées d''un flocon, dont 23 rééditions de la série Diamant & Perle. Sorti en France en novembre 2008 (jour inconnu : 1er novembre mis par convention).'
);

insert into cartilou.cartes_maison
  (id, extension_id, numero, ordre, nom, categorie, illustrateur, version_normale, version_holo, note)
values
  ('cl-calendrier2008-1', 'cl-calendrier2008', '1', 1, 'Pikachu', 'Pokémon', 'Sumiyoshi Kizuki', false, true,
   'Promo DP DP16, holographique, avec un flocon (la carte du 24 décembre, d''après Bulbapedia).'),
  ('cl-calendrier2008-2', 'cl-calendrier2008', '2', 2, 'Riolu', 'Pokémon', 'Ken Sugimori', true, false,
   'Réédition de Diamant & Perle 61/130, avec un flocon.'),
  ('cl-calendrier2008-3', 'cl-calendrier2008', '3', 3, 'Chaglam', 'Pokémon', 'Ken Sugimori', true, false,
   'Réédition de Diamant & Perle 83/130, avec un flocon.'),
  ('cl-calendrier2008-4', 'cl-calendrier2008', '4', 4, 'Rapion', 'Pokémon', 'Kouki Saitou', true, false,
   'Réédition de Diamant & Perle 99/130, avec un flocon.'),
  ('cl-calendrier2008-5', 'cl-calendrier2008', '5', 5, 'Moufouette', 'Pokémon', 'Ken Sugimori', true, false,
   'Réédition de Diamant & Perle 102/130, avec un flocon.'),
  ('cl-calendrier2008-6', 'cl-calendrier2008', '6', 6, 'Blizzaroi', 'Pokémon', 'Kazuyuki Kano', true, false,
   'Réédition de Trésors Mystérieux 19/123, avec un flocon.'),
  ('cl-calendrier2008-7', 'cl-calendrier2008', '7', 7, 'Korillon', 'Pokémon', 'Emi Yoshida', true, false,
   'Réédition de Trésors Mystérieux 42/123, avec un flocon.'),
  ('cl-calendrier2008-8', 'cl-calendrier2008', '8', 8, 'Carmache', 'Pokémon', 'Ken Sugimori', true, false,
   'Réédition de Trésors Mystérieux 48/123, avec un flocon.'),
  ('cl-calendrier2008-9', 'cl-calendrier2008', '9', 9, 'Ptiravi', 'Pokémon', 'Yuka Morii', true, false,
   'Réédition de Trésors Mystérieux 52/123, avec un flocon.'),
  ('cl-calendrier2008-10', 'cl-calendrier2008', '10', 10, 'Keunotor', 'Pokémon', 'Yusuke Ohmura', true, false,
   'Réédition de Trésors Mystérieux 73/123, avec un flocon.'),
  ('cl-calendrier2008-11', 'cl-calendrier2008', '11', 11, 'Archéomire', 'Pokémon', 'Ken Sugimori', true, false,
   'Réédition de Trésors Mystérieux 74/123, avec un flocon.'),
  ('cl-calendrier2008-12', 'cl-calendrier2008', '12', 12, 'Crikzik', 'Pokémon', 'Atsuko Nishida', true, false,
   'Réédition de Trésors Mystérieux 86/123, avec un flocon.'),
  ('cl-calendrier2008-13', 'cl-calendrier2008', '13', 13, 'Lixy', 'Pokémon', 'Lee HyunJung', true, false,
   'Réédition de Trésors Mystérieux 98/123, avec un flocon.'),
  ('cl-calendrier2008-14', 'cl-calendrier2008', '14', 14, 'Blizzi', 'Pokémon', 'Ken Sugimori', true, false,
   'Réédition de Trésors Mystérieux 101/123, avec un flocon.'),
  ('cl-calendrier2008-15', 'cl-calendrier2008', '15', 15, 'Dimoret', 'Pokémon', 'Kagemaru Himeno', true, false,
   'Réédition de Merveilles Secrètes 40/132, avec un flocon.'),
  ('cl-calendrier2008-16', 'cl-calendrier2008', '16', 16, 'Cheniti Cape Plante', 'Pokémon', 'Kouki Saitou', true, false,
   'Réédition de Merveilles Secrètes 78/132, avec un flocon.'),
  ('cl-calendrier2008-17', 'cl-calendrier2008', '17', 17, 'Mustéflott', 'Pokémon', 'Kouki Saitou', true, false,
   'Réédition de Duels au sommet 37/106, avec un flocon.'),
  ('cl-calendrier2008-18', 'cl-calendrier2008', '18', 18, 'Mustébouée', 'Pokémon', 'Masakazu Fukuda', true, false,
   'Réédition de Duels au sommet 61/106, avec un flocon.'),
  ('cl-calendrier2008-19', 'cl-calendrier2008', '19', 19, 'Givrali', 'Pokémon', 'Masakazu Fukuda', true, false,
   'Réédition d''Aube Majestueuse 20/100, avec un flocon.'),
  ('cl-calendrier2008-20', 'cl-calendrier2008', '20', 20, 'Ouisticram', 'Pokémon', 'Naoyo Kimura', true, false,
   'Réédition d''Aube Majestueuse 57/100, avec un flocon.'),
  ('cl-calendrier2008-21', 'cl-calendrier2008', '21', 21, 'Apitrini', 'Pokémon', 'Midori Harada', true, false,
   'Réédition d''Aube Majestueuse 59/100, avec un flocon.'),
  ('cl-calendrier2008-22', 'cl-calendrier2008', '22', 22, 'Goinfrex', 'Pokémon', 'Masakazu Fukuda', true, false,
   'Réédition d''Aube Majestueuse 68/100, avec un flocon.'),
  ('cl-calendrier2008-23', 'cl-calendrier2008', '23', 23, 'Tiplouf', 'Pokémon', 'Naoyo Kimura', true, false,
   'Réédition d''Aube Majestueuse 72/100, avec un flocon.'),
  ('cl-calendrier2008-24', 'cl-calendrier2008', '24', 24, 'Tortipouss', 'Pokémon', 'Naoyo Kimura', true, false,
   'Réédition d''Aube Majestueuse 78/100, avec un flocon.');
