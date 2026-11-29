-- =====================================================================
-- Catalogue maison — Pikachu World Collection 2010 (9 cartes, une par langue).
--
-- À exécuter UNE SEULE FOIS dans l'éditeur SQL de Supabase, après la
-- migration 20261129190000_catalogue_maison.sql.
--
-- Source (lue le 30/11/2026) :
-- - Bulbapedia, « World Collection (TCG) » : 9 cartes Pikachu inédites, une
--   par langue (anglais, italien, coréen, espagnol, japonais, allemand,
--   français, polonais, portugais), chacune avec sa propre illustration,
--   toutes holographiques à bord doré ; sortie au Japon le 08/07/2010, boîte
--   anglaise en novembre 2010 ; illustrateur de chaque carte.
--
-- Choix de Cartilou (décisions du 30/11/2026) : collection gardée entière ;
-- noms en français (« Pikachu »), langue de chaque carte dans sa note
-- (colonne « langue » de l'extension à « fr », faute d'autre valeur possible
-- pour l'instant) ; numérotées de 1 à 9 dans l'ordre de Bulbapedia.
-- Variante japonaise « 7-Eleven » (dos vert, vendue seulement au Japon) non
-- reprise. Date : « novembre 2010 » (boîte anglaise), jour inconnu ; 1er
-- novembre mis par convention. Rareté laissée vide. Images : pas encore
-- déposées.
--
-- Licence de ces données : CC BY-NC-SA 3.0 (voir supabase/catalogue/LISEZMOI.md).
-- =====================================================================

insert into cartilou.extensions_maison
  (id, bloc, apres, nom, date_sortie, total_imprime, langue, sources, note)
values (
  'cl-pwc2010',
  'divers',
  null,
  'Pikachu World Collection 2010',
  '2010-11-01',
  null,
  'fr',
  'Bulbapedia, « World Collection (TCG) » (CC BY-NC-SA 2.5)',
  '9 cartes Pikachu inédites, chacune dans une langue différente (voir la note de chaque carte), holographiques à bord doré. Sortie au Japon le 8 juillet 2010, boîte anglaise en novembre 2010 (jour inconnu : 1er novembre mis par convention). Noms donnés en français.'
);

insert into cartilou.cartes_maison
  (id, extension_id, numero, ordre, nom, categorie, illustrateur, version_normale, version_holo, note)
values
  ('cl-pwc2010-1', 'cl-pwc2010', '1', 1, 'Pikachu', 'Pokémon', 'Kouki Saitou', false, true,
   'Carte en anglais, holographique à bord doré, illustration propre à cette langue.'),
  ('cl-pwc2010-2', 'cl-pwc2010', '2', 2, 'Pikachu', 'Pokémon', 'Mitsuhiro Arita', false, true,
   'Carte en italien, holographique à bord doré, illustration propre à cette langue.'),
  ('cl-pwc2010-3', 'cl-pwc2010', '3', 3, 'Pikachu', 'Pokémon', 'Masakazu Fukuda', false, true,
   'Carte en coréen, holographique à bord doré, illustration propre à cette langue.'),
  ('cl-pwc2010-4', 'cl-pwc2010', '4', 4, 'Pikachu', 'Pokémon', 'Kagemaru Himeno', false, true,
   'Carte en espagnol, holographique à bord doré, illustration propre à cette langue.'),
  ('cl-pwc2010-5', 'cl-pwc2010', '5', 5, 'Pikachu', 'Pokémon', 'Ken Sugimori', false, true,
   'Carte en japonais, holographique à bord doré, illustration propre à cette langue.'),
  ('cl-pwc2010-6', 'cl-pwc2010', '6', 6, 'Pikachu', 'Pokémon', 'Naoki Saito', false, true,
   'Carte en allemand, holographique à bord doré, illustration propre à cette langue.'),
  ('cl-pwc2010-7', 'cl-pwc2010', '7', 7, 'Pikachu', 'Pokémon', 'Atsuko Nishida', false, true,
   'Carte en français, holographique à bord doré, illustration propre à cette langue.'),
  ('cl-pwc2010-8', 'cl-pwc2010', '8', 8, 'Pikachu', 'Pokémon', 'Kanako Eo', false, true,
   'Carte en polonais, holographique à bord doré, illustration propre à cette langue.'),
  ('cl-pwc2010-9', 'cl-pwc2010', '9', 9, 'Pikachu', 'Pokémon', 'Midori Harada', false, true,
   'Carte en portugais, holographique à bord doré, illustration propre à cette langue.');
