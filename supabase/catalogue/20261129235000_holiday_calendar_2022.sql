-- =====================================================================
-- Catalogue maison — Holiday Calendar 2022 (8 cartes promo, en anglais).
--
-- À exécuter UNE SEULE FOIS dans l'éditeur SQL de Supabase, après la
-- migration 20261129190000_catalogue_maison.sql.
--
-- Sources (lues le 29/11/2026) :
-- - The Pokémon Company, page « Pokémon TCG: Holiday Calendar »
--   (https://www.pokemon.com/uk/pokemon-tcg/product-gallery/holiday-calendar) :
--   sortie le 01/09/2022, « eight foil promo cards » (huit cartes brillantes),
--   dont deux Pokémon V et un Pokémon VMAX ;
-- - Bulbapedia, page « Sword & Shield TCG Series merchandise », partie
--   Holiday Calendar (redirection de « Holiday Calendar 2022 ») : liste et
--   ordre des cartes, carte d'origine de chacune ;
-- - TCGdex, cartes d'origine (swsh1-48, swsh2-55, swsh3-49, swsh6-10,
--   swsh6-32, swsh6-45, swsh6-46, swshp-SWSH153) : nom, illustrateur ;
-- - PokéGuardian, « Holiday Calendar Promos Revealed, Includes Snowflake
--   Stamped Pikachu » (23/08/2022) : Pikachu SWSH153 dessiné par sowsow
--   (TCGdex n'en donne pas l'illustrateur), seule carte qui n'est pas une
--   réédition.
--
-- Choix de Cartilou (comme les calendriers 2023 à 2025, décisions du
-- 29/11/2026) : numérotées de 1 à 8 dans l'ordre de Bulbapedia, numéro
-- imprimé dans la note ; en anglais (option « seulement en anglais » de
-- l'utilisateur).
-- Non vérifié : que ce calendrier ne soit pas sorti en France (aucune page
-- Poképédia trouvée, contrairement aux calendriers 2023 à 2025) ; rareté
-- laissée vide.
-- Images : pas encore déposées (colonne « image » vide).
--
-- Licence de ces données : CC BY-NC-SA 3.0 (voir supabase/catalogue/LISEZMOI.md).
-- =====================================================================

insert into cartilou.extensions_maison
  (id, bloc, apres, nom, date_sortie, total_imprime, langue, sources, note)
values (
  'cl-calendrier2022',
  'divers',
  null,
  'Holiday Calendar 2022',
  '2022-09-01',
  null,
  'en',
  'The Pokémon Company, « Pokémon TCG: Holiday Calendar » ; Bulbapedia, « Sword & Shield TCG Series merchandise » (CC BY-NC-SA 2.5) ; TCGdex, cartes d''origine ; PokéGuardian (illustrateur du Pikachu)',
  'Calendrier de l''Avent du JCC, sorti en anglais : 8 cartes promo brillantes, marquées d''un flocon.'
);

insert into cartilou.cartes_maison
  (id, extension_id, numero, ordre, nom, categorie, illustrateur, version_holo, note)
values
  ('cl-calendrier2022-1', 'cl-calendrier2022', '1', 1, 'Lapras',                 'Pokémon', 'Kazuma Koda',     true,
   'Réédition de Sword & Shield 048/202, avec un flocon.'),
  ('cl-calendrier2022-2', 'cl-calendrier2022', '2', 2, 'Eiscue V',               'Pokémon', 'PLANETA Tsuji',   true,
   'Réédition de Rebel Clash 055/192, avec un flocon.'),
  ('cl-calendrier2022-3', 'cl-calendrier2022', '3', 3, 'Beartic',                'Pokémon', 'Masakazu Fukuda', true,
   'Réédition de Darkness Ablaze 049/189, avec un flocon.'),
  ('cl-calendrier2022-4', 'cl-calendrier2022', '4', 4, 'Abomasnow',              'Pokémon', 'Akira Komayama',  true,
   'Réédition de Chilling Reign 010/198, avec un flocon.'),
  ('cl-calendrier2022-5', 'cl-calendrier2022', '5', 5, 'Delibird',               'Pokémon', 'Narumi Sato',     true,
   'Réédition de Chilling Reign 032/198, avec un flocon.'),
  ('cl-calendrier2022-6', 'cl-calendrier2022', '6', 6, 'Ice Rider Calyrex V',    'Pokémon', 'D.A.G Inc.',      true,
   'Réédition de Chilling Reign 045/198, avec un flocon.'),
  ('cl-calendrier2022-7', 'cl-calendrier2022', '7', 7, 'Ice Rider Calyrex VMAX', 'Pokémon', '5ban Graphics',   true,
   'Réédition de Chilling Reign 046/198, avec un flocon.'),
  ('cl-calendrier2022-8', 'cl-calendrier2022', '8', 8, 'Pikachu',                'Pokémon', 'sowsow',          true,
   'Promo SWSH153, avec un flocon (seule carte du calendrier qui n''est pas une réédition, d''après PokéGuardian).');
