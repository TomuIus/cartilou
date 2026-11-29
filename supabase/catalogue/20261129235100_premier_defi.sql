-- =====================================================================
-- Catalogue maison — Premier Défi (8 cartes Dresseur du Jeu de Figurines
-- à Collectionner, JFC).
--
-- À exécuter UNE SEULE FOIS dans l'éditeur SQL de Supabase, après la
-- migration 20261129190000_catalogue_maison.sql.
--
-- Source (lue le 29/11/2026) :
-- - Poképédia, « Le Premier Défi (JFC) »
--   (https://www.pokepedia.fr/Le_Premier_D%C3%A9fi_(JFC)) : première
--   extension du Jeu de Figurines à Collectionner (éditeur Kaiyodo), seule
--   sortie en France, le 21/09/2006 ; nom anglais « Next Quest » ; liste des
--   8 cartes Dresseur, numérotées 1/8 à 8/8.
--
-- Ce ne sont pas des cartes du JCC, mais les cartes Dresseur de ce jeu de
-- figurines (les figurines elles-mêmes ne sont pas reprises). Rangées dans
-- Divers, comme chez PokéCardex (décision de l'utilisateur du 29/11/2026).
-- Numéros : ceux des cartes (1 à 8), total imprimé 8.
-- Non indiqués par Poképédia : rareté, illustrateurs, versions (version
-- normale mise par défaut, non vérifié).
-- Images : pas encore déposées (colonne « image » vide).
--
-- Licence de ces données : CC BY-NC-SA 3.0 (voir supabase/catalogue/LISEZMOI.md).
-- =====================================================================

insert into cartilou.extensions_maison
  (id, bloc, apres, nom, date_sortie, total_imprime, langue, sources, note)
values (
  'cl-premierdefi',
  'divers',
  null,
  'Premier Défi',
  '2006-09-21',
  8,
  'fr',
  'Poképédia, « Le Premier Défi (JFC) » (CC BY-NC-SA 3.0)',
  'Cartes Dresseur de la première extension du Jeu de Figurines à Collectionner (JFC), la seule sortie en France. Pas des cartes du JCC.'
);

insert into cartilou.cartes_maison
  (id, extension_id, numero, ordre, nom, categorie, version_normale)
values
  ('cl-premierdefi-1', 'cl-premierdefi', '1', 1, 'Guérison totale', 'Dresseur', true),
  ('cl-premierdefi-2', 'cl-premierdefi', '2', 2, 'Méga lancer',     'Dresseur', true),
  ('cl-premierdefi-3', 'cl-premierdefi', '3', 3, 'Rappel max',      'Dresseur', true),
  ('cl-premierdefi-4', 'cl-premierdefi', '4', 4, 'Ramasser',        'Dresseur', true),
  ('cl-premierdefi-5', 'cl-premierdefi', '5', 5, 'Case échange',    'Dresseur', true),
  ('cl-premierdefi-6', 'cl-premierdefi', '6', 6, 'Échange',         'Dresseur', true),
  ('cl-premierdefi-7', 'cl-premierdefi', '7', 7, 'Précision X',     'Dresseur', true),
  ('cl-premierdefi-8', 'cl-premierdefi', '8', 8, 'Attaque X',       'Dresseur', true);
