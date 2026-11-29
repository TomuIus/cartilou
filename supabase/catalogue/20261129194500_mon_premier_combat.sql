-- =====================================================================
-- Catalogue maison — Mon premier combat (48 cartes, 4 mini-decks).
--
-- À exécuter UNE SEULE FOIS dans l'éditeur SQL de Supabase, après la
-- migration 20261129190000_catalogue_maison.sql.
--
-- Sources (lues le 29/11/2026) :
-- - Poképédia, « Mon premier combat »
--   (https://www.pokepedia.fr/Mon_premier_combat) : date de sortie en
--   France (29/09/2023), contenu des quatre mini-decks, nombre
--   d'exemplaires, « premier Pokémon » et « première carte Énergie » ;
-- - Poképédia, pages des cartes (« Bulbizarre (Mon premier combat
--   Bulbizarre) »…) : illustrateur, catégorie, rareté (« Aucune »),
--   rééditions de Potion, Échange et des Énergies ;
-- - Bulbapedia, « My First Battle (TCG) »
--   (https://bulbapedia.bulbagarden.net/wiki/My_First_Battle_(TCG)) : cartes
--   sans numéro ; premier Pokémon et Énergie de départ à bordure bleue ;
-- - vérifié par l'utilisateur sur ses cartes : le symbole de la Potion
--   change d'un mini-deck à l'autre ; le Bulbizarre à bordure bleue est
--   différent de l'autre.
--
-- Choix de Cartilou (décisions du 29/11/2026) :
-- - 48 cartes différentes, 12 par mini-deck : les 10 noms du mini-deck,
--   plus le premier Pokémon et la première Énergie à bordure bleue, comptés
--   à part ; les deux cartes du même nom se distinguent par leur note ;
-- - les cartes ne portent pas de numéro : numéro = initiale du mini-deck
--   + rang (B1 à B12 Bulbizarre, P1 à P12 Pikachu, S1 à S12 Salamèche,
--   C1 à C12 Carapuce), dans l'ordre de Poképédia, chaque carte à bordure
--   bleue avant son double ;
-- - rangée dans le bloc « Kit du dresseur », comme chez PokéCardex, en
--   tête (la plus récente : le dernier kit de TCGdex date de 2017).
--
-- Illustrateurs : ceux de Poképédia. TCGdex (version anglaise « My First
-- Battle », mfb) en donne d'autres pour trois cartes : Ortide
-- (« Natsumi Yashida »), Caninos (« Mina Nakai ») et Arcanin
-- (« nisimana ») ; ceux de Poképédia ont été vérifiés par l'utilisateur
-- sur ses cartes (29/11/2026).
-- Versions : normale seulement (aucune version holo ou reverse indiquée,
-- ni par Poképédia ni par TCGdex).
-- Images : déposées à part (dossier « cl-monpremiercombat », fichiers
-- B1, B2… ; voir LISEZMOI.md et relier_images.sql).
--
-- Licence de ces données : CC BY-NC-SA 3.0 (voir supabase/catalogue/LISEZMOI.md).
-- =====================================================================

insert into cartilou.extensions_maison
  (id, bloc, apres, nom, date_sortie, total_imprime, langue, sources, note)
values (
  'cl-monpremiercombat',
  'kits',
  null,
  'Mon premier combat',
  '2023-09-29',
  null,
  'fr',
  'Poképédia, « Mon premier combat » et pages des cartes (CC BY-NC-SA 3.0) ; Bulbapedia, « My First Battle (TCG) » (CC BY-NC-SA 2.5) ; vérifications de l''utilisateur sur ses cartes',
  'Coffret pour apprendre à jouer : deck Bulbizarre et Pikachu, deck Salamèche et Carapuce, chacun formé de deux mini-decks de 17 cartes. Cartes sans numéro, numérotées ici par l''initiale du mini-deck (B, P, S, C) et leur rang. Le premier Pokémon et la première Énergie de chaque mini-deck ont une bordure bleue.'
);

insert into cartilou.cartes_maison
  (id, extension_id, numero, ordre, nom, rarete, categorie, illustrateur, version_normale, note)
values
  ('cl-monpremiercombat-B1', 'cl-monpremiercombat', 'B1', 1, 'Bulbizarre', 'Aucune', 'Pokémon', 'Saya Tsuruta', true,
   'Mini-deck Bulbizarre. Bordure bleue : premier Pokémon du mini-deck.'),
  ('cl-monpremiercombat-B2', 'cl-monpremiercombat', 'B2', 2, 'Bulbizarre', 'Aucune', 'Pokémon', 'Saya Tsuruta', true,
   'Mini-deck Bulbizarre. Bordure normale (l''autre exemplaire a une bordure bleue).'),
  ('cl-monpremiercombat-B3', 'cl-monpremiercombat', 'B3', 3, 'Herbizarre', 'Aucune', 'Pokémon', 'Narumi Sato', true,
   'Mini-deck Bulbizarre. 2 exemplaires dans le mini-deck.'),
  ('cl-monpremiercombat-B4', 'cl-monpremiercombat', 'B4', 4, 'Mystherbe', 'Aucune', 'Pokémon', 'Gemi', true,
   'Mini-deck Bulbizarre. 2 exemplaires dans le mini-deck.'),
  ('cl-monpremiercombat-B5', 'cl-monpremiercombat', 'B5', 5, 'Ortide', 'Aucune', 'Pokémon', 'Natsumi Yoshida', true,
   'Mini-deck Bulbizarre.'),
  ('cl-monpremiercombat-B6', 'cl-monpremiercombat', 'B6', 6, 'Noeunoeuf', 'Aucune', 'Pokémon', 'Jerky', true,
   'Mini-deck Bulbizarre. 2 exemplaires dans le mini-deck.'),
  ('cl-monpremiercombat-B7', 'cl-monpremiercombat', 'B7', 7, 'Noadkoko', 'Aucune', 'Pokémon', 'nagimiso', true,
   'Mini-deck Bulbizarre.'),
  ('cl-monpremiercombat-B8', 'cl-monpremiercombat', 'B8', 8, 'Insécateur', 'Aucune', 'Pokémon', 'Kouki Saitou', true,
   'Mini-deck Bulbizarre.'),
  ('cl-monpremiercombat-B9', 'cl-monpremiercombat', 'B9', 9, 'Potion', 'Aucune', 'Dresseur', 'Ayaka Yoshida', true,
   'Mini-deck Bulbizarre. Symbole du mini-deck. Réédition de Potion (Set de Base 94), avec l''illustration de Potion (Écarlate et Violet 188).'),
  ('cl-monpremiercombat-B10', 'cl-monpremiercombat', 'B10', 10, 'Échange', 'Aucune', 'Dresseur', 'Studio Bora Inc.', true,
   'Mini-deck Bulbizarre. Symbole du mini-deck. Réédition de Transfert (Set de Base 95), avec l''illustration d''Échange (Écarlate et Violet 194).'),
  ('cl-monpremiercombat-B11', 'cl-monpremiercombat', 'B11', 11, 'Énergie Plante de base', 'Aucune', 'Énergie', null, true,
   'Mini-deck Bulbizarre. Bordure bleue : première carte Énergie du mini-deck.'),
  ('cl-monpremiercombat-B12', 'cl-monpremiercombat', 'B12', 12, 'Énergie Plante de base', 'Aucune', 'Énergie', null, true,
   'Mini-deck Bulbizarre. Bordure normale (l''autre exemplaire a une bordure bleue). 3 exemplaires dans le mini-deck.'),
  ('cl-monpremiercombat-P1', 'cl-monpremiercombat', 'P1', 13, 'Pikachu', 'Aucune', 'Pokémon', 'saino misaki', true,
   'Mini-deck Pikachu. Bordure bleue : premier Pokémon du mini-deck.'),
  ('cl-monpremiercombat-P2', 'cl-monpremiercombat', 'P2', 14, 'Pikachu', 'Aucune', 'Pokémon', 'saino misaki', true,
   'Mini-deck Pikachu. Bordure normale (l''autre exemplaire a une bordure bleue).'),
  ('cl-monpremiercombat-P3', 'cl-monpremiercombat', 'P3', 15, 'Raichu', 'Aucune', 'Pokémon', 'Kariya', true,
   'Mini-deck Pikachu. 2 exemplaires dans le mini-deck.'),
  ('cl-monpremiercombat-P4', 'cl-monpremiercombat', 'P4', 16, 'Magnéti', 'Aucune', 'Pokémon', 'Shibuzoh.', true,
   'Mini-deck Pikachu. 2 exemplaires dans le mini-deck.'),
  ('cl-monpremiercombat-P5', 'cl-monpremiercombat', 'P5', 17, 'Magnéton', 'Aucune', 'Pokémon', 'GOSSAN', true,
   'Mini-deck Pikachu.'),
  ('cl-monpremiercombat-P6', 'cl-monpremiercombat', 'P6', 18, 'Voltorbe', 'Aucune', 'Pokémon', 'OKACHEKE', true,
   'Mini-deck Pikachu. 2 exemplaires dans le mini-deck.'),
  ('cl-monpremiercombat-P7', 'cl-monpremiercombat', 'P7', 19, 'Électrode', 'Aucune', 'Pokémon', 'miki kudo', true,
   'Mini-deck Pikachu.'),
  ('cl-monpremiercombat-P8', 'cl-monpremiercombat', 'P8', 20, 'Élektek', 'Aucune', 'Pokémon', 'hncl', true,
   'Mini-deck Pikachu.'),
  ('cl-monpremiercombat-P9', 'cl-monpremiercombat', 'P9', 21, 'Potion', 'Aucune', 'Dresseur', 'Ayaka Yoshida', true,
   'Mini-deck Pikachu. Symbole du mini-deck. Réédition de Potion (Set de Base 94), avec l''illustration de Potion (Écarlate et Violet 188).'),
  ('cl-monpremiercombat-P10', 'cl-monpremiercombat', 'P10', 22, 'Échange', 'Aucune', 'Dresseur', 'Studio Bora Inc.', true,
   'Mini-deck Pikachu. Symbole du mini-deck. Réédition de Transfert (Set de Base 95), avec l''illustration d''Échange (Écarlate et Violet 194).'),
  ('cl-monpremiercombat-P11', 'cl-monpremiercombat', 'P11', 23, 'Énergie Électrique de base', 'Aucune', 'Énergie', null, true,
   'Mini-deck Pikachu. Bordure bleue : première carte Énergie du mini-deck.'),
  ('cl-monpremiercombat-P12', 'cl-monpremiercombat', 'P12', 24, 'Énergie Électrique de base', 'Aucune', 'Énergie', null, true,
   'Mini-deck Pikachu. Bordure normale (l''autre exemplaire a une bordure bleue). 3 exemplaires dans le mini-deck.'),
  ('cl-monpremiercombat-S1', 'cl-monpremiercombat', 'S1', 25, 'Salamèche', 'Aucune', 'Pokémon', 'Kurata So', true,
   'Mini-deck Salamèche. Bordure bleue : premier Pokémon du mini-deck.'),
  ('cl-monpremiercombat-S2', 'cl-monpremiercombat', 'S2', 26, 'Salamèche', 'Aucune', 'Pokémon', 'Kurata So', true,
   'Mini-deck Salamèche. Bordure normale (l''autre exemplaire a une bordure bleue).'),
  ('cl-monpremiercombat-S3', 'cl-monpremiercombat', 'S3', 27, 'Reptincel', 'Aucune', 'Pokémon', 'kirisAki', true,
   'Mini-deck Salamèche. 2 exemplaires dans le mini-deck.'),
  ('cl-monpremiercombat-S4', 'cl-monpremiercombat', 'S4', 28, 'Goupix', 'Aucune', 'Pokémon', 'Mina Nakai', true,
   'Mini-deck Salamèche. 2 exemplaires dans le mini-deck.'),
  ('cl-monpremiercombat-S5', 'cl-monpremiercombat', 'S5', 29, 'Feunard', 'Aucune', 'Pokémon', 'Kagemaru Himeno', true,
   'Mini-deck Salamèche.'),
  ('cl-monpremiercombat-S6', 'cl-monpremiercombat', 'S6', 30, 'Caninos', 'Aucune', 'Pokémon', 'Yuu Nishida', true,
   'Mini-deck Salamèche. 2 exemplaires dans le mini-deck.'),
  ('cl-monpremiercombat-S7', 'cl-monpremiercombat', 'S7', 31, 'Arcanin', 'Aucune', 'Pokémon', 'nisimono', true,
   'Mini-deck Salamèche.'),
  ('cl-monpremiercombat-S8', 'cl-monpremiercombat', 'S8', 32, 'Magmar', 'Aucune', 'Pokémon', 'Ryuta Fuse', true,
   'Mini-deck Salamèche.'),
  ('cl-monpremiercombat-S9', 'cl-monpremiercombat', 'S9', 33, 'Potion', 'Aucune', 'Dresseur', 'Ayaka Yoshida', true,
   'Mini-deck Salamèche. Symbole du mini-deck. Réédition de Potion (Set de Base 94), avec l''illustration de Potion (Écarlate et Violet 188).'),
  ('cl-monpremiercombat-S10', 'cl-monpremiercombat', 'S10', 34, 'Échange', 'Aucune', 'Dresseur', 'Studio Bora Inc.', true,
   'Mini-deck Salamèche. Symbole du mini-deck. Réédition de Transfert (Set de Base 95), avec l''illustration d''Échange (Écarlate et Violet 194).'),
  ('cl-monpremiercombat-S11', 'cl-monpremiercombat', 'S11', 35, 'Énergie Feu de base', 'Aucune', 'Énergie', null, true,
   'Mini-deck Salamèche. Bordure bleue : première carte Énergie du mini-deck.'),
  ('cl-monpremiercombat-S12', 'cl-monpremiercombat', 'S12', 36, 'Énergie Feu de base', 'Aucune', 'Énergie', null, true,
   'Mini-deck Salamèche. Bordure normale (l''autre exemplaire a une bordure bleue). 3 exemplaires dans le mini-deck.'),
  ('cl-monpremiercombat-C1', 'cl-monpremiercombat', 'C1', 37, 'Carapuce', 'Aucune', 'Pokémon', 'ryoma uratsuka', true,
   'Mini-deck Carapuce. Bordure bleue : premier Pokémon du mini-deck.'),
  ('cl-monpremiercombat-C2', 'cl-monpremiercombat', 'C2', 38, 'Carapuce', 'Aucune', 'Pokémon', 'ryoma uratsuka', true,
   'Mini-deck Carapuce. Bordure normale (l''autre exemplaire a une bordure bleue).'),
  ('cl-monpremiercombat-C3', 'cl-monpremiercombat', 'C3', 39, 'Carabaffe', 'Aucune', 'Pokémon', 'Hitoshi Ariga', true,
   'Mini-deck Carapuce. 2 exemplaires dans le mini-deck.'),
  ('cl-monpremiercombat-C4', 'cl-monpremiercombat', 'C4', 40, 'Ptitard', 'Aucune', 'Pokémon', '0313', true,
   'Mini-deck Carapuce. 2 exemplaires dans le mini-deck.'),
  ('cl-monpremiercombat-C5', 'cl-monpremiercombat', 'C5', 41, 'Têtarte', 'Aucune', 'Pokémon', 'Mizue', true,
   'Mini-deck Carapuce.'),
  ('cl-monpremiercombat-C6', 'cl-monpremiercombat', 'C6', 42, 'Magicarpe', 'Aucune', 'Pokémon', 'Amelicart', true,
   'Mini-deck Carapuce. 2 exemplaires dans le mini-deck.'),
  ('cl-monpremiercombat-C7', 'cl-monpremiercombat', 'C7', 43, 'Léviator', 'Aucune', 'Pokémon', 'NC Empire', true,
   'Mini-deck Carapuce.'),
  ('cl-monpremiercombat-C8', 'cl-monpremiercombat', 'C8', 44, 'Lokhlass', 'Aucune', 'Pokémon', 'Akira Komayama', true,
   'Mini-deck Carapuce.'),
  ('cl-monpremiercombat-C9', 'cl-monpremiercombat', 'C9', 45, 'Potion', 'Aucune', 'Dresseur', 'Ayaka Yoshida', true,
   'Mini-deck Carapuce. Symbole du mini-deck. Réédition de Potion (Set de Base 94), avec l''illustration de Potion (Écarlate et Violet 188).'),
  ('cl-monpremiercombat-C10', 'cl-monpremiercombat', 'C10', 46, 'Échange', 'Aucune', 'Dresseur', 'Studio Bora Inc.', true,
   'Mini-deck Carapuce. Symbole du mini-deck. Réédition de Transfert (Set de Base 95), avec l''illustration d''Échange (Écarlate et Violet 194).'),
  ('cl-monpremiercombat-C11', 'cl-monpremiercombat', 'C11', 47, 'Énergie Eau de base', 'Aucune', 'Énergie', null, true,
   'Mini-deck Carapuce. Bordure bleue : première carte Énergie du mini-deck.'),
  ('cl-monpremiercombat-C12', 'cl-monpremiercombat', 'C12', 48, 'Énergie Eau de base', 'Aucune', 'Énergie', null, true,
   'Mini-deck Carapuce. Bordure normale (l''autre exemplaire a une bordure bleue). 3 exemplaires dans le mini-deck.');
