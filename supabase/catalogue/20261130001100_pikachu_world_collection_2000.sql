-- =====================================================================
-- Catalogue maison — Pikachu World Collection 2000 (9 cartes, une par langue).
--
-- À exécuter UNE SEULE FOIS dans l'éditeur SQL de Supabase, après la
-- migration 20261129190000_catalogue_maison.sql.
--
-- Sources (lues le 30/11/2026) :
-- - Bulbapedia, « Pikachu World Collection (TCG) » : 9 cartes Pikachu en neuf
--   langues (anglais, allemand, portugais, espagnol, chinois, néerlandais,
--   italien, français, coréen), rééditions d'anciennes cartes Pikachu avec un
--   tampon doré en forme de queue de Pikachu ; vendue seulement au Pokémon
--   Park 2000 de Sydney, du 12/09 au 04/10/2000 ; liste et ordre des cartes ;
-- - TCGdex, cartes d'origine (basep-24, basep-25, basep-1, basep-26,
--   base2-60, basep-4, basep-27, basep-28, base1-58) : noms français quand
--   TCGdex les a (sinon « Pikachu »), illustrateurs.
--
-- Choix de Cartilou (décisions du 30/11/2026) : collection gardée entière ;
-- noms en français, langue de chaque carte dans sa note (colonne « langue »
-- de l'extension à « fr », faute d'autre valeur possible pour l'instant) ;
-- numérotées de 1 à 9 dans l'ordre de Bulbapedia.
-- Non vérifié : versions (normale mise par défaut) ; rareté laissée vide.
-- Images : pas encore déposées.
--
-- Licence de ces données : CC BY-NC-SA 3.0 (voir supabase/catalogue/LISEZMOI.md).
-- =====================================================================

insert into cartilou.extensions_maison
  (id, bloc, apres, nom, date_sortie, total_imprime, langue, sources, note)
values (
  'cl-pwc2000',
  'divers',
  null,
  'Pikachu World Collection 2000',
  '2000-09-12',
  null,
  'fr',
  'Bulbapedia, « Pikachu World Collection (TCG) » (CC BY-NC-SA 2.5) ; TCGdex, cartes d''origine (noms français, illustrateurs)',
  '9 cartes Pikachu, chacune dans une langue différente (voir la note de chaque carte), vendues au Pokémon Park 2000 de Sydney pendant les Jeux olympiques. Noms donnés en français.'
);

insert into cartilou.cartes_maison
  (id, extension_id, numero, ordre, nom, categorie, illustrateur, version_normale, version_holo, note)
values
  ('cl-pwc2000-1', 'cl-pwc2000', '1', 1, 'Pikachu de ________', 'Pokémon', 'Kagemaru Himeno', true, false,
   'Carte en anglais. Réédition de Promo Wizards 24, avec un tampon doré en forme de queue de Pikachu.'),
  ('cl-pwc2000-2', 'cl-pwc2000', '2', 2, 'Pikachu volant', 'Pokémon', 'Toshinao Aoki', true, false,
   'Carte en allemand. Réédition de Promo Wizards 25, avec un tampon doré en forme de queue de Pikachu.'),
  ('cl-pwc2000-3', 'cl-pwc2000', '3', 3, 'Pikachu', 'Pokémon', 'Keiji Kinebuchi', true, false,
   'Carte en portugais. Réédition de Promo Wizards 1, avec un tampon doré en forme de queue de Pikachu.'),
  ('cl-pwc2000-4', 'cl-pwc2000', '4', 4, 'Pikachu', 'Pokémon', 'Gakuji Nomoto', true, false,
   'Carte en espagnol. Réédition de Promo Wizards 26, avec un tampon doré en forme de queue de Pikachu.'),
  ('cl-pwc2000-5', 'cl-pwc2000', '5', 5, 'Pikachu', 'Pokémon', 'Ken Sugimori', true, false,
   'Carte en chinois. Réédition de Jungle 60/64, avec un tampon doré en forme de queue de Pikachu.'),
  ('cl-pwc2000-6', 'cl-pwc2000', '6', 6, 'Pikachu', 'Pokémon', 'Ken Sugimori', true, false,
   'Carte en néerlandais. Réédition de Promo Wizards 4, avec un tampon doré en forme de queue de Pikachu.'),
  ('cl-pwc2000-7', 'cl-pwc2000', '7', 7, 'Pikachu', 'Pokémon', 'Atsuko Nishida', true, false,
   'Carte en italien. Réédition de Promo Wizards 27, avec un tampon doré en forme de queue de Pikachu.'),
  ('cl-pwc2000-8', 'cl-pwc2000', '8', 8, 'Pikachu surfeur', 'Pokémon', 'Toshinao Aoki', true, false,
   'Carte en français. Réédition de Promo Wizards 28, avec un tampon doré en forme de queue de Pikachu.'),
  ('cl-pwc2000-9', 'cl-pwc2000', '9', 9, 'Pikachu', 'Pokémon', 'Mitsuhiro Arita', true, false,
   'Carte en coréen. Réédition de Set de Base 58/102, avec un tampon doré en forme de queue de Pikachu.');
