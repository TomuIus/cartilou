-- =====================================================================
-- Catalogue maison — Pokémon Überraschungskalender (calendrier allemand de
-- 2010, 24 cartes promo). Chez PokéCardex : « Calendrier Pokémon 2010 ».
--
-- À exécuter UNE SEULE FOIS dans l'éditeur SQL de Supabase, après la
-- migration 20261129190000_catalogue_maison.sql.
--
-- Sources (lues le 30/11/2026) :
-- - Bulbapedia, « Pokémon Surprise Calendar (TCG) » (nom allemand
--   « Pokémon Überraschungskalender ») : sorti en octobre 2010, 24 cartes de
--   HeartGold SoulSilver et Déchaînement (liste, numéros) ;
-- - Bulbapedia, « HeartGold & SoulSilver German TCG Series merchandise » :
--   Cadoizo (Delibird), carte du 24 décembre, holographique Cosmo avec un
--   flocon argenté ; les autres avec un flocon doré ;
-- - TCGdex, cartes d'origine (hgss1, hgss2) : noms français, illustrateurs.
--
-- Choix de Cartilou (décisions du 30/11/2026) : calendrier gardé bien qu'il
-- soit en allemand ; noms en français (ceux des cartes d'origine), langue
-- indiquée dans la note de chaque carte (colonne « langue » de l'extension à
-- « fr », faute d'autre valeur possible pour l'instant) ; numérotées de 1 à 24
-- dans l'ordre de Bulbapedia, numéro imprimé dans la note.
-- Non vérifié : qu'aucune version française ou anglaise n'existe.
-- Date : « octobre 2010 », jour inconnu ; 1er octobre mis par convention.
-- Versions : holo pour Cadoizo, normale pour les autres (déduit de
-- Bulbapedia). Rareté laissée vide. Images : pas encore déposées.
--
-- Licence de ces données : CC BY-NC-SA 3.0 (voir supabase/catalogue/LISEZMOI.md).
-- =====================================================================

insert into cartilou.extensions_maison
  (id, bloc, apres, nom, date_sortie, total_imprime, langue, sources, note)
values (
  'cl-calendrier2010',
  'divers',
  null,
  'Überraschungskalender (2010)',
  '2010-10-01',
  null,
  'fr',
  'Bulbapedia, « Pokémon Surprise Calendar (TCG) » et « HeartGold & SoulSilver German TCG Series merchandise » (CC BY-NC-SA 2.5) ; TCGdex, cartes d''origine (noms français, illustrateurs)',
  'Calendrier de l''Avent allemand (« Pokémon Überraschungskalender ») : 24 cartes en allemand, rééditions marquées d''un flocon. Sorti en octobre 2010 (jour inconnu : 1er octobre mis par convention). Noms donnés en français.'
);

insert into cartilou.cartes_maison
  (id, extension_id, numero, ordre, nom, categorie, illustrateur, version_normale, version_holo, note)
values
  ('cl-calendrier2010-1', 'cl-calendrier2010', '1', 1, 'Corayon', 'Pokémon', 'TOKIYA', true, false,
   'Carte en allemand. Réédition de HeartGold SoulSilver 37/123, avec un flocon doré (d''après Bulbapedia).'),
  ('cl-calendrier2010-2', 'cl-calendrier2010', '2', 2, 'Cadoizo', 'Pokémon', 'sui', false, true,
   'Carte en allemand. Réédition de HeartGold SoulSilver 39/123, avec un flocon argenté, holographique Cosmo (la carte du 24 décembre, d''après Bulbapedia).'),
  ('cl-calendrier2010-3', 'cl-calendrier2010', '3', 3, 'Écrémeuh', 'Pokémon', 'Miki Tanaka', true, false,
   'Carte en allemand. Réédition de HeartGold SoulSilver 47/123, avec un flocon doré (d''après Bulbapedia).'),
  ('cl-calendrier2010-4', 'cl-calendrier2010', '4', 4, 'Germignon', 'Pokémon', 'Shin Nagasawa', true, false,
   'Carte en allemand. Réédition de HeartGold SoulSilver 59/123, avec un flocon doré (d''après Bulbapedia).'),
  ('cl-calendrier2010-5', 'cl-calendrier2010', '5', 5, 'Mélofée', 'Pokémon', 'Masakazu Fukuda', true, false,
   'Carte en allemand. Réédition de HeartGold SoulSilver 60/123, avec un flocon doré (d''après Bulbapedia).'),
  ('cl-calendrier2010-6', 'cl-calendrier2010', '6', 6, 'Héricendre', 'Pokémon', 'Kagemaru Himeno', true, false,
   'Carte en allemand. Réédition de HeartGold SoulSilver 61/123, avec un flocon doré (d''après Bulbapedia).'),
  ('cl-calendrier2010-7', 'cl-calendrier2010', '7', 7, 'Caninos', 'Pokémon', 'Naoki Saito', true, false,
   'Carte en allemand. Réédition de HeartGold SoulSilver 65/123, avec un flocon doré (d''après Bulbapedia).'),
  ('cl-calendrier2010-8', 'cl-calendrier2010', '8', 8, 'Hoothoot', 'Pokémon', 'Suwama Chiaki', true, false,
   'Carte en allemand. Réédition de HeartGold SoulSilver 66/123, avec un flocon doré (d''après Bulbapedia).'),
  ('cl-calendrier2010-9', 'cl-calendrier2010', '9', 9, 'Smogo', 'Pokémon', 'Hajime Kusajima', true, false,
   'Carte en allemand. Réédition de HeartGold SoulSilver 70/123, avec un flocon doré (d''après Bulbapedia).'),
  ('cl-calendrier2010-10', 'cl-calendrier2010', '10', 10, 'Magicarpe', 'Pokémon', 'Mitsuhiro Arita', true, false,
   'Carte en allemand. Réédition de HeartGold SoulSilver 72/123, avec un flocon doré (d''après Bulbapedia).'),
  ('cl-calendrier2010-11', 'cl-calendrier2010', '11', 11, 'Wattouat', 'Pokémon', 'Masakazu Fukuda', true, false,
   'Carte en allemand. Réédition de HeartGold SoulSilver 73/123, avec un flocon doré (d''après Bulbapedia).'),
  ('cl-calendrier2010-12', 'cl-calendrier2010', '12', 12, 'Marill', 'Pokémon', 'Kouki Saitou', true, false,
   'Carte en allemand. Réédition de HeartGold SoulSilver 74/123, avec un flocon doré (d''après Bulbapedia).'),
  ('cl-calendrier2010-13', 'cl-calendrier2010', '13', 13, 'Miaouss', 'Pokémon', 'Kagemaru Himeno', true, false,
   'Carte en allemand. Réédition de HeartGold SoulSilver 75/123, avec un flocon doré (d''après Bulbapedia).'),
  ('cl-calendrier2010-14', 'cl-calendrier2010', '14', 14, 'Paras', 'Pokémon', 'Midori Harada', true, false,
   'Carte en allemand. Réédition de HeartGold SoulSilver 76/123, avec un flocon doré (d''après Bulbapedia).'),
  ('cl-calendrier2010-15', 'cl-calendrier2010', '15', 15, 'Pikachu', 'Pokémon', 'match', true, false,
   'Carte en allemand. Réédition de HeartGold SoulSilver 78/123, avec un flocon doré (d''après Bulbapedia).'),
  ('cl-calendrier2010-16', 'cl-calendrier2010', '16', 16, 'Stari', 'Pokémon', 'Kagemaru Himeno', true, false,
   'Carte en allemand. Réédition de HeartGold SoulSilver 84/123, avec un flocon doré (d''après Bulbapedia).'),
  ('cl-calendrier2010-17', 'cl-calendrier2010', '17', 17, 'Kaiminus', 'Pokémon', 'kawayoo', true, false,
   'Carte en allemand. Réédition de HeartGold SoulSilver 86/123, avec un flocon doré (d''après Bulbapedia).'),
  ('cl-calendrier2010-18', 'cl-calendrier2010', '18', 18, 'Capumain', 'Pokémon', 'Ken Sugimori', true, false,
   'Carte en allemand. Réédition de Déchaînement 43/95, avec un flocon doré (d''après Bulbapedia).'),
  ('cl-calendrier2010-19', 'cl-calendrier2010', '19', 19, 'Loupio', 'Pokémon', 'sui', true, false,
   'Carte en allemand. Réédition de Déchaînement 48/95, avec un flocon doré (d''après Bulbapedia).'),
  ('cl-calendrier2010-20', 'cl-calendrier2010', '20', 20, 'Hypotrempe', 'Pokémon', 'Shin Nagasawa', true, false,
   'Carte en allemand. Réédition de Déchaînement 49/95, avec un flocon doré (d''après Bulbapedia).'),
  ('cl-calendrier2010-21', 'cl-calendrier2010', '21', 21, 'Embrylex', 'Pokémon', 'Kouki Saitou', true, false,
   'Carte en allemand. Réédition de Déchaînement 51/95, avec un flocon doré (d''après Bulbapedia).'),
  ('cl-calendrier2010-22', 'cl-calendrier2010', '22', 22, 'Natu', 'Pokémon', 'sui', true, false,
   'Carte en allemand. Réédition de Déchaînement 55/95, avec un flocon doré (d''après Bulbapedia).'),
  ('cl-calendrier2010-23', 'cl-calendrier2010', '23', 23, 'Onix', 'Pokémon', 'MAHOU', true, false,
   'Carte en allemand. Réédition de Déchaînement 56/95, avec un flocon doré (d''après Bulbapedia).'),
  ('cl-calendrier2010-24', 'cl-calendrier2010', '24', 24, 'Riolu', 'Pokémon', 'Kouki Saitou', true, false,
   'Carte en allemand. Réédition de Déchaînement 60/95, avec un flocon doré (d''après Bulbapedia).');
