-- =====================================================================
-- Catalogue maison — Pokémon Art Academy (2015, 12 cartes de concours).
--
-- À exécuter UNE SEULE FOIS dans l'éditeur SQL de Supabase, après la
-- migration 20261129190000_catalogue_maison.sql.
--
-- Sources (lues le 30/11/2026) :
-- - Bulbapedia, « Illustration contests », partie « Pokémon Art Academy
--   Competition » : concours en Amérique du Nord et en Europe et Océanie
--   (France comprise), du 18/02 au 29/03/2015, catégories « Dress-Up
--   Pikachu » et « Your Favorite Pokémon » ; 6 gagnants par zone, chacun
--   recevant 100 exemplaires d'une carte du JCC portant son dessin ; liste
--   des cartes et pseudonymes des gagnants (illustrateurs) ;
-- - Bulbapedia, « Kecleon (Art Academy Promo) » et « Mew (Art Academy
--   Promo) » : cartes pas encore sorties en anglais, pages écrites d'après une
--   carte française (Kecleon) et allemande (Mew) ; Kecleon créé exprès ;
-- - Bulbanews, « Pokémon Art Academy competition announced » : cartes
--   envoyées à l'automne 2015.
--
-- Choix de Cartilou (décisions du 30/11/2026) : les 12 cartes, numérotées de
-- 1 à 12 dans l'ordre de Bulbapedia (Amérique du Nord, puis Europe et
-- Océanie) ; noms en français ; langue dans la note de chaque carte, « non
-- vérifiée » pour les 10 cartes dont aucune source ne la donne.
-- Date : automne 2015, jour inconnu ; 1er octobre 2015 mis par convention.
-- Non vérifié : langue de 10 cartes, versions (normale par défaut), rareté
-- (laissée vide). Images : pas encore déposées.
--
-- Licence de ces données : CC BY-NC-SA 3.0 (voir supabase/catalogue/LISEZMOI.md).
-- =====================================================================

insert into cartilou.extensions_maison
  (id, bloc, apres, nom, date_sortie, total_imprime, langue, sources, note)
values (
  'cl-artacademy',
  'divers',
  null,
  'Pokémon Art Academy (2015)',
  '2015-10-01',
  null,
  'fr',
  'Bulbapedia, « Illustration contests », « Kecleon (Art Academy Promo) », « Mew (Art Academy Promo) » (CC BY-NC-SA 2.5) ; Bulbanews, « Pokémon Art Academy competition announced »',
  'Cartes du concours de dessin Pokémon Art Academy de 2015 (Amérique du Nord, Europe et Océanie) : chaque gagnant a reçu 100 exemplaires de sa carte. Envoyées à l''automne 2015 (jour inconnu : 1er octobre mis par convention). Langue dans la note de chaque carte ; noms donnés en français.'
);

insert into cartilou.cartes_maison
  (id, extension_id, numero, ordre, nom, categorie, illustrateur, version_normale, note)
values
  ('cl-artacademy-1', 'cl-artacademy', '1', 1, 'Pikachu', 'Pokémon', 'Xime', true,
   'Langue non vérifiée (probablement l''anglais). Concours Pokémon Art Academy, Amérique du Nord, catégorie « Pikachu déguisé » ; dessin de Xime, 100 exemplaires remis au gagnant.'),
  ('cl-artacademy-2', 'cl-artacademy', '2', 2, 'Pikachu', 'Pokémon', 'Ashley', true,
   'Langue non vérifiée (probablement l''anglais). Concours Pokémon Art Academy, Amérique du Nord, catégorie « Pikachu déguisé » ; dessin de Ashley, 100 exemplaires remis au gagnant.'),
  ('cl-artacademy-3', 'cl-artacademy', '3', 3, 'Pikachu', 'Pokémon', 'Me!', true,
   'Langue non vérifiée (probablement l''anglais). Concours Pokémon Art Academy, Amérique du Nord, catégorie « Pikachu déguisé » ; dessin de Me!, 100 exemplaires remis au gagnant.'),
  ('cl-artacademy-4', 'cl-artacademy', '4', 4, 'Primo-Kyogre-EX', 'Pokémon', 'Mireil', true,
   'Langue non vérifiée (probablement l''anglais). Concours Pokémon Art Academy, Amérique du Nord, catégorie « Ton Pokémon préféré » ; dessin de Mireil, 100 exemplaires remis au gagnant.'),
  ('cl-artacademy-5', 'cl-artacademy', '5', 5, 'Bouldeneu', 'Pokémon', 'Gosha', true,
   'Langue non vérifiée (probablement l''anglais). Concours Pokémon Art Academy, Amérique du Nord, catégorie « Ton Pokémon préféré » ; dessin de Gosha, 100 exemplaires remis au gagnant.'),
  ('cl-artacademy-6', 'cl-artacademy', '6', 6, 'Marisson', 'Pokémon', 'Gabi', true,
   'Langue non vérifiée (probablement l''anglais). Concours Pokémon Art Academy, Amérique du Nord, catégorie « Ton Pokémon préféré » ; dessin de Gabi, 100 exemplaires remis au gagnant.'),
  ('cl-artacademy-7', 'cl-artacademy', '7', 7, 'Pikachu', 'Pokémon', 'Lily-Chan', true,
   'Langue non vérifiée (sans doute celle du gagnant). Concours Pokémon Art Academy, Europe et Océanie, catégorie « Pikachu déguisé » ; dessin de Lily-Chan, 100 exemplaires remis au gagnant.'),
  ('cl-artacademy-8', 'cl-artacademy', '8', 8, 'Pikachu', 'Pokémon', 'Rhivern', true,
   'Langue non vérifiée (sans doute celle du gagnant). Concours Pokémon Art Academy, Europe et Océanie, catégorie « Pikachu déguisé » ; dessin de Rhivern, 100 exemplaires remis au gagnant.'),
  ('cl-artacademy-9', 'cl-artacademy', '9', 9, 'Pikachu', 'Pokémon', 'Meli', true,
   'Langue non vérifiée (sans doute celle du gagnant). Concours Pokémon Art Academy, Europe et Océanie, catégorie « Pikachu déguisé » ; dessin de Meli, 100 exemplaires remis au gagnant.'),
  ('cl-artacademy-10', 'cl-artacademy', '10', 10, 'Mew', 'Pokémon', 'Phanpy', true,
   'Carte en allemand (d''après Bulbapedia). Concours Pokémon Art Academy, Europe et Océanie, catégorie « Ton Pokémon préféré » ; dessin de Phanpy, 100 exemplaires remis au gagnant.'),
  ('cl-artacademy-11', 'cl-artacademy', '11', 11, 'Kecleon', 'Pokémon', 'Scarlett*', true,
   'Carte en français (d''après Bulbapedia). Concours Pokémon Art Academy, Europe et Océanie, catégorie « Ton Pokémon préféré » ; dessin de Scarlett*, 100 exemplaires remis au gagnant. Carte créée pour le concours (aucun Kecleon dans la série XY à l''époque, d''après Bulbapedia).'),
  ('cl-artacademy-12', 'cl-artacademy', '12', 12, 'Goupelin', 'Pokémon', 'Peegeray', true,
   'Langue non vérifiée (sans doute celle du gagnant). Concours Pokémon Art Academy, Europe et Océanie, catégorie « Ton Pokémon préféré » ; dessin de Peegeray, 100 exemplaires remis au gagnant.');
