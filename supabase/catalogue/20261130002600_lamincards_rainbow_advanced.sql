-- =====================================================================
-- Catalogue maison — Lamincards Rainbow Advanced (2005) (150 cartes, éditeur Edibas).
--
-- À exécuter UNE SEULE FOIS dans l'éditeur SQL de Supabase, après la
-- migration 20261129190000_catalogue_maison.sql.
--
-- Sources (lues le 30/11/2026) :
-- - Bulbapedia, « Pokémon Rainbow Lamincards Advanced » : fabriquées en 2005, surtout des Pokémon de la troisième génération, quelques dresseurs, un Pokédex et des Pokémon de la première génération ; mêmes illustrations que la série italienne Vertical Lamincards Advanced (2004) ; éditions espagnole, française et allemande ; liste des 150
--   cartes (noms anglais) ;
-- - Bulbapedia, « Pokémon Lamincards » et « Edibas Collections » : 6 séries
--   de Lamincards (cartes plastifiées) faites par l'éditeur italien Edibas
--   de 2004 à 2006 ;
-- - Bulbapedia, « List of French Pokémon names » : noms français des Pokémon.
--
-- Ce ne sont pas des cartes du JCC. Chez PokéCardex : « Lamincards 2006 ».
-- Choix de Cartilou (décisions du 30/11/2026) : seulement les deux séries
-- sorties en français d'après Bulbapedia (les autres plus tard peut-être) ;
-- numéros 1 à 150 de la liste de Bulbapedia ; noms français ; catégorie
-- « Pokémon » pour les Pokémon, vide pour les autres cartes (dresseurs,
-- équipes, Pokédex).
-- Date : 2005 d'après Bulbapedia (2006 chez PokéCardex), jour inconnu ; 1er janvier 2005 mis par convention.
-- Non vérifié : illustrateurs (non donnés), versions (normale par défaut),
-- rareté (laissée vide).
-- Écart : n° 1 « Bulbizarre » chez Bulbapedia, « Sacha, Pierre et Flora »
-- chez PokéCardex (comme dans la série italienne Vertical Advanced) ; les
-- 149 autres cartes sont les mêmes. Bulbapedia suivi, à vérifier sur la carte.
-- Images : pas encore déposées.
--
-- Licence de ces données : CC BY-NC-SA 3.0 (voir supabase/catalogue/LISEZMOI.md).
-- =====================================================================

insert into cartilou.extensions_maison
  (id, bloc, apres, nom, date_sortie, total_imprime, langue, sources, note)
values (
  'cl-lamincardsadv',
  'divers',
  null,
  'Lamincards Rainbow Advanced',
  '2005-01-01',
  150,
  'fr',
  'Bulbapedia, « Pokémon Rainbow Lamincards Advanced », « Pokémon Lamincards », « Edibas Collections », « List of French Pokémon names » (CC BY-NC-SA 2.5)',
  'Cartes plastifiées de l''éditeur italien Edibas (Lamincards), édition française : surtout des Pokémon de la troisième génération, des dresseurs du dessin animé et un Pokédex. Pas des cartes du JCC. Année 2005 d''après Bulbapedia, 2006 d''après PokéCardex (jour inconnu : 1er janvier 2005 mis par convention).'
);

insert into cartilou.cartes_maison
  (id, extension_id, numero, ordre, nom, categorie, version_normale, note)
values
  ('cl-lamincardsadv-1', 'cl-lamincardsadv', '1', 1, 'Bulbizarre', 'Pokémon', true, 'N° 1 d''après Bulbapedia ; PokéCardex donne « Sacha, Pierre et Flora » à ce numéro (comme la série italienne Vertical Advanced) : à vérifier sur la carte.'),
  ('cl-lamincardsadv-2', 'cl-lamincardsadv', '2', 2, 'Sacha', null, true, null),
  ('cl-lamincardsadv-3', 'cl-lamincardsadv', '3', 3, 'Pierre', null, true, null),
  ('cl-lamincardsadv-4', 'cl-lamincardsadv', '4', 4, 'Professeur Seko', null, true, null),
  ('cl-lamincardsadv-5', 'cl-lamincardsadv', '5', 5, 'Flora', null, true, null),
  ('cl-lamincardsadv-6', 'cl-lamincardsadv', '6', 6, 'Max', null, true, null),
  ('cl-lamincardsadv-7', 'cl-lamincardsadv', '7', 7, 'Team Magma', null, true, null),
  ('cl-lamincardsadv-8', 'cl-lamincardsadv', '8', 8, 'Team Rocket', null, true, null),
  ('cl-lamincardsadv-9', 'cl-lamincardsadv', '9', 9, 'Team Aqua', null, true, null),
  ('cl-lamincardsadv-10', 'cl-lamincardsadv', '10', 10, 'Arcko', 'Pokémon', true, null),
  ('cl-lamincardsadv-11', 'cl-lamincardsadv', '11', 11, 'Massko', 'Pokémon', true, null),
  ('cl-lamincardsadv-12', 'cl-lamincardsadv', '12', 12, 'Jungko', 'Pokémon', true, null),
  ('cl-lamincardsadv-13', 'cl-lamincardsadv', '13', 13, 'Poussifeu', 'Pokémon', true, null),
  ('cl-lamincardsadv-14', 'cl-lamincardsadv', '14', 14, 'Galifeu', 'Pokémon', true, null),
  ('cl-lamincardsadv-15', 'cl-lamincardsadv', '15', 15, 'Braségali', 'Pokémon', true, null),
  ('cl-lamincardsadv-16', 'cl-lamincardsadv', '16', 16, 'Gobou', 'Pokémon', true, null),
  ('cl-lamincardsadv-17', 'cl-lamincardsadv', '17', 17, 'Flobio', 'Pokémon', true, null),
  ('cl-lamincardsadv-18', 'cl-lamincardsadv', '18', 18, 'Laggron', 'Pokémon', true, null),
  ('cl-lamincardsadv-19', 'cl-lamincardsadv', '19', 19, 'Medhyèna', 'Pokémon', true, null),
  ('cl-lamincardsadv-20', 'cl-lamincardsadv', '20', 20, 'Grahyèna', 'Pokémon', true, null),
  ('cl-lamincardsadv-21', 'cl-lamincardsadv', '21', 21, 'Zigzaton', 'Pokémon', true, null),
  ('cl-lamincardsadv-22', 'cl-lamincardsadv', '22', 22, 'Linéon', 'Pokémon', true, null),
  ('cl-lamincardsadv-23', 'cl-lamincardsadv', '23', 23, 'Chenipotte', 'Pokémon', true, null),
  ('cl-lamincardsadv-24', 'cl-lamincardsadv', '24', 24, 'Armulys', 'Pokémon', true, null),
  ('cl-lamincardsadv-25', 'cl-lamincardsadv', '25', 25, 'Charmillon', 'Pokémon', true, null),
  ('cl-lamincardsadv-26', 'cl-lamincardsadv', '26', 26, 'Blindalys', 'Pokémon', true, null),
  ('cl-lamincardsadv-27', 'cl-lamincardsadv', '27', 27, 'Papinox', 'Pokémon', true, null),
  ('cl-lamincardsadv-28', 'cl-lamincardsadv', '28', 28, 'Nénupiot', 'Pokémon', true, null),
  ('cl-lamincardsadv-29', 'cl-lamincardsadv', '29', 29, 'Lombre', 'Pokémon', true, null),
  ('cl-lamincardsadv-30', 'cl-lamincardsadv', '30', 30, 'Ludicolo', 'Pokémon', true, null),
  ('cl-lamincardsadv-31', 'cl-lamincardsadv', '31', 31, 'Grainipiot', 'Pokémon', true, null),
  ('cl-lamincardsadv-32', 'cl-lamincardsadv', '32', 32, 'Pifeuil', 'Pokémon', true, null),
  ('cl-lamincardsadv-33', 'cl-lamincardsadv', '33', 33, 'Tengalice', 'Pokémon', true, null),
  ('cl-lamincardsadv-34', 'cl-lamincardsadv', '34', 34, 'Nirondelle', 'Pokémon', true, null),
  ('cl-lamincardsadv-35', 'cl-lamincardsadv', '35', 35, 'Hélédelle', 'Pokémon', true, null),
  ('cl-lamincardsadv-36', 'cl-lamincardsadv', '36', 36, 'Goélise', 'Pokémon', true, null),
  ('cl-lamincardsadv-37', 'cl-lamincardsadv', '37', 37, 'Bekipan', 'Pokémon', true, null),
  ('cl-lamincardsadv-38', 'cl-lamincardsadv', '38', 38, 'Tarsal', 'Pokémon', true, null),
  ('cl-lamincardsadv-39', 'cl-lamincardsadv', '39', 39, 'Kirlia', 'Pokémon', true, null),
  ('cl-lamincardsadv-40', 'cl-lamincardsadv', '40', 40, 'Gardevoir', 'Pokémon', true, null),
  ('cl-lamincardsadv-41', 'cl-lamincardsadv', '41', 41, 'Arakdo', 'Pokémon', true, null),
  ('cl-lamincardsadv-42', 'cl-lamincardsadv', '42', 42, 'Maskadra', 'Pokémon', true, null),
  ('cl-lamincardsadv-43', 'cl-lamincardsadv', '43', 43, 'Balignon', 'Pokémon', true, null),
  ('cl-lamincardsadv-44', 'cl-lamincardsadv', '44', 44, 'Chapignon', 'Pokémon', true, null),
  ('cl-lamincardsadv-45', 'cl-lamincardsadv', '45', 45, 'Parecool', 'Pokémon', true, null),
  ('cl-lamincardsadv-46', 'cl-lamincardsadv', '46', 46, 'Vigoroth', 'Pokémon', true, null),
  ('cl-lamincardsadv-47', 'cl-lamincardsadv', '47', 47, 'Monaflèmit', 'Pokémon', true, null),
  ('cl-lamincardsadv-48', 'cl-lamincardsadv', '48', 48, 'Ningale', 'Pokémon', true, null),
  ('cl-lamincardsadv-49', 'cl-lamincardsadv', '49', 49, 'Ninjask', 'Pokémon', true, null),
  ('cl-lamincardsadv-50', 'cl-lamincardsadv', '50', 50, 'Munja', 'Pokémon', true, null),
  ('cl-lamincardsadv-51', 'cl-lamincardsadv', '51', 51, 'Chuchmur', 'Pokémon', true, null),
  ('cl-lamincardsadv-52', 'cl-lamincardsadv', '52', 52, 'Ramboum', 'Pokémon', true, null),
  ('cl-lamincardsadv-53', 'cl-lamincardsadv', '53', 53, 'Brouhabam', 'Pokémon', true, null),
  ('cl-lamincardsadv-54', 'cl-lamincardsadv', '54', 54, 'Makuhita', 'Pokémon', true, null),
  ('cl-lamincardsadv-55', 'cl-lamincardsadv', '55', 55, 'Hariyama', 'Pokémon', true, null),
  ('cl-lamincardsadv-56', 'cl-lamincardsadv', '56', 56, 'Azurill', 'Pokémon', true, null),
  ('cl-lamincardsadv-57', 'cl-lamincardsadv', '57', 57, 'Marill', 'Pokémon', true, null),
  ('cl-lamincardsadv-58', 'cl-lamincardsadv', '58', 58, 'Azumarill', 'Pokémon', true, null),
  ('cl-lamincardsadv-59', 'cl-lamincardsadv', '59', 59, 'Tarinor', 'Pokémon', true, null),
  ('cl-lamincardsadv-60', 'cl-lamincardsadv', '60', 60, 'Skitty', 'Pokémon', true, null),
  ('cl-lamincardsadv-61', 'cl-lamincardsadv', '61', 61, 'Delcatty', 'Pokémon', true, null),
  ('cl-lamincardsadv-62', 'cl-lamincardsadv', '62', 62, 'Ténéfix', 'Pokémon', true, null),
  ('cl-lamincardsadv-63', 'cl-lamincardsadv', '63', 63, 'Mysdibule', 'Pokémon', true, null),
  ('cl-lamincardsadv-64', 'cl-lamincardsadv', '64', 64, 'Galekid', 'Pokémon', true, null),
  ('cl-lamincardsadv-65', 'cl-lamincardsadv', '65', 65, 'Galegon', 'Pokémon', true, null),
  ('cl-lamincardsadv-66', 'cl-lamincardsadv', '66', 66, 'Galeking', 'Pokémon', true, null),
  ('cl-lamincardsadv-67', 'cl-lamincardsadv', '67', 67, 'Méditikka', 'Pokémon', true, null),
  ('cl-lamincardsadv-68', 'cl-lamincardsadv', '68', 68, 'Charmina', 'Pokémon', true, null),
  ('cl-lamincardsadv-69', 'cl-lamincardsadv', '69', 69, 'Dynavolt', 'Pokémon', true, null),
  ('cl-lamincardsadv-70', 'cl-lamincardsadv', '70', 70, 'Élecsprint', 'Pokémon', true, null),
  ('cl-lamincardsadv-71', 'cl-lamincardsadv', '71', 71, 'Posipi', 'Pokémon', true, null),
  ('cl-lamincardsadv-72', 'cl-lamincardsadv', '72', 72, 'Négapi', 'Pokémon', true, null),
  ('cl-lamincardsadv-73', 'cl-lamincardsadv', '73', 73, 'Muciole', 'Pokémon', true, null),
  ('cl-lamincardsadv-74', 'cl-lamincardsadv', '74', 74, 'Lumivole', 'Pokémon', true, null),
  ('cl-lamincardsadv-75', 'cl-lamincardsadv', '75', 75, 'Rosélia', 'Pokémon', true, null),
  ('cl-lamincardsadv-76', 'cl-lamincardsadv', '76', 76, 'Gloupti', 'Pokémon', true, null),
  ('cl-lamincardsadv-77', 'cl-lamincardsadv', '77', 77, 'Avaltout', 'Pokémon', true, null),
  ('cl-lamincardsadv-78', 'cl-lamincardsadv', '78', 78, 'Carvanha', 'Pokémon', true, null),
  ('cl-lamincardsadv-79', 'cl-lamincardsadv', '79', 79, 'Sharpedo', 'Pokémon', true, null),
  ('cl-lamincardsadv-80', 'cl-lamincardsadv', '80', 80, 'Wailmer', 'Pokémon', true, null),
  ('cl-lamincardsadv-81', 'cl-lamincardsadv', '81', 81, 'Wailord', 'Pokémon', true, null),
  ('cl-lamincardsadv-82', 'cl-lamincardsadv', '82', 82, 'Chamallot', 'Pokémon', true, null),
  ('cl-lamincardsadv-83', 'cl-lamincardsadv', '83', 83, 'Camérupt', 'Pokémon', true, null),
  ('cl-lamincardsadv-84', 'cl-lamincardsadv', '84', 84, 'Volcaropod', 'Pokémon', true, null),
  ('cl-lamincardsadv-85', 'cl-lamincardsadv', '85', 85, 'Chartor', 'Pokémon', true, null),
  ('cl-lamincardsadv-86', 'cl-lamincardsadv', '86', 86, 'Spoink', 'Pokémon', true, null),
  ('cl-lamincardsadv-87', 'cl-lamincardsadv', '87', 87, 'Groret', 'Pokémon', true, null),
  ('cl-lamincardsadv-88', 'cl-lamincardsadv', '88', 88, 'Spinda', 'Pokémon', true, null),
  ('cl-lamincardsadv-89', 'cl-lamincardsadv', '89', 89, 'Kraknoix', 'Pokémon', true, null),
  ('cl-lamincardsadv-90', 'cl-lamincardsadv', '90', 90, 'Vibraninf', 'Pokémon', true, null),
  ('cl-lamincardsadv-91', 'cl-lamincardsadv', '91', 91, 'Libégon', 'Pokémon', true, null),
  ('cl-lamincardsadv-92', 'cl-lamincardsadv', '92', 92, 'Cacnea', 'Pokémon', true, null),
  ('cl-lamincardsadv-93', 'cl-lamincardsadv', '93', 93, 'Cacturne', 'Pokémon', true, null),
  ('cl-lamincardsadv-94', 'cl-lamincardsadv', '94', 94, 'Tylton', 'Pokémon', true, null),
  ('cl-lamincardsadv-95', 'cl-lamincardsadv', '95', 95, 'Altaria', 'Pokémon', true, null),
  ('cl-lamincardsadv-96', 'cl-lamincardsadv', '96', 96, 'Mangriff', 'Pokémon', true, null),
  ('cl-lamincardsadv-97', 'cl-lamincardsadv', '97', 97, 'Séviper', 'Pokémon', true, null),
  ('cl-lamincardsadv-98', 'cl-lamincardsadv', '98', 98, 'Séléroc', 'Pokémon', true, null),
  ('cl-lamincardsadv-99', 'cl-lamincardsadv', '99', 99, 'Solaroc', 'Pokémon', true, null),
  ('cl-lamincardsadv-100', 'cl-lamincardsadv', '100', 100, 'Barloche', 'Pokémon', true, null),
  ('cl-lamincardsadv-101', 'cl-lamincardsadv', '101', 101, 'Barbicha', 'Pokémon', true, null),
  ('cl-lamincardsadv-102', 'cl-lamincardsadv', '102', 102, 'Écrapince', 'Pokémon', true, null),
  ('cl-lamincardsadv-103', 'cl-lamincardsadv', '103', 103, 'Colhomard', 'Pokémon', true, null),
  ('cl-lamincardsadv-104', 'cl-lamincardsadv', '104', 104, 'Balbuto', 'Pokémon', true, null),
  ('cl-lamincardsadv-105', 'cl-lamincardsadv', '105', 105, 'Kaorine', 'Pokémon', true, null),
  ('cl-lamincardsadv-106', 'cl-lamincardsadv', '106', 106, 'Lilia', 'Pokémon', true, null),
  ('cl-lamincardsadv-107', 'cl-lamincardsadv', '107', 107, 'Vacilys', 'Pokémon', true, null),
  ('cl-lamincardsadv-108', 'cl-lamincardsadv', '108', 108, 'Anorith', 'Pokémon', true, null),
  ('cl-lamincardsadv-109', 'cl-lamincardsadv', '109', 109, 'Armaldo', 'Pokémon', true, null),
  ('cl-lamincardsadv-110', 'cl-lamincardsadv', '110', 110, 'Barpau', 'Pokémon', true, null),
  ('cl-lamincardsadv-111', 'cl-lamincardsadv', '111', 111, 'Milobellus', 'Pokémon', true, null),
  ('cl-lamincardsadv-112', 'cl-lamincardsadv', '112', 112, 'Morphéo', 'Pokémon', true, null),
  ('cl-lamincardsadv-113', 'cl-lamincardsadv', '113', 113, 'Kecleon', 'Pokémon', true, null),
  ('cl-lamincardsadv-114', 'cl-lamincardsadv', '114', 114, 'Polichombr', 'Pokémon', true, null),
  ('cl-lamincardsadv-115', 'cl-lamincardsadv', '115', 115, 'Branette', 'Pokémon', true, null),
  ('cl-lamincardsadv-116', 'cl-lamincardsadv', '116', 116, 'Skelénox', 'Pokémon', true, null),
  ('cl-lamincardsadv-117', 'cl-lamincardsadv', '117', 117, 'Téraclope', 'Pokémon', true, null),
  ('cl-lamincardsadv-118', 'cl-lamincardsadv', '118', 118, 'Tropius', 'Pokémon', true, null),
  ('cl-lamincardsadv-119', 'cl-lamincardsadv', '119', 119, 'Éoko', 'Pokémon', true, null),
  ('cl-lamincardsadv-120', 'cl-lamincardsadv', '120', 120, 'Absol', 'Pokémon', true, null),
  ('cl-lamincardsadv-121', 'cl-lamincardsadv', '121', 121, 'Pichu', 'Pokémon', true, null),
  ('cl-lamincardsadv-122', 'cl-lamincardsadv', '122', 122, 'Pikachu', 'Pokémon', true, null),
  ('cl-lamincardsadv-123', 'cl-lamincardsadv', '123', 123, 'Raichu', 'Pokémon', true, null),
  ('cl-lamincardsadv-124', 'cl-lamincardsadv', '124', 124, 'Okéoké', 'Pokémon', true, null),
  ('cl-lamincardsadv-125', 'cl-lamincardsadv', '125', 125, 'Stalgamin', 'Pokémon', true, null),
  ('cl-lamincardsadv-126', 'cl-lamincardsadv', '126', 126, 'Oniglali', 'Pokémon', true, null),
  ('cl-lamincardsadv-127', 'cl-lamincardsadv', '127', 127, 'Obalie', 'Pokémon', true, null),
  ('cl-lamincardsadv-128', 'cl-lamincardsadv', '128', 128, 'Phogleur', 'Pokémon', true, null),
  ('cl-lamincardsadv-129', 'cl-lamincardsadv', '129', 129, 'Kaimorse', 'Pokémon', true, null),
  ('cl-lamincardsadv-130', 'cl-lamincardsadv', '130', 130, 'Coquiperl', 'Pokémon', true, null),
  ('cl-lamincardsadv-131', 'cl-lamincardsadv', '131', 131, 'Serpang', 'Pokémon', true, null),
  ('cl-lamincardsadv-132', 'cl-lamincardsadv', '132', 132, 'Rosabyss', 'Pokémon', true, null),
  ('cl-lamincardsadv-133', 'cl-lamincardsadv', '133', 133, 'Relicanth', 'Pokémon', true, null),
  ('cl-lamincardsadv-134', 'cl-lamincardsadv', '134', 134, 'Lovdisc', 'Pokémon', true, null),
  ('cl-lamincardsadv-135', 'cl-lamincardsadv', '135', 135, 'Draby', 'Pokémon', true, null),
  ('cl-lamincardsadv-136', 'cl-lamincardsadv', '136', 136, 'Drackhaus', 'Pokémon', true, null),
  ('cl-lamincardsadv-137', 'cl-lamincardsadv', '137', 137, 'Drattak', 'Pokémon', true, null),
  ('cl-lamincardsadv-138', 'cl-lamincardsadv', '138', 138, 'Terhal', 'Pokémon', true, null),
  ('cl-lamincardsadv-139', 'cl-lamincardsadv', '139', 139, 'Métang', 'Pokémon', true, null),
  ('cl-lamincardsadv-140', 'cl-lamincardsadv', '140', 140, 'Métalosse', 'Pokémon', true, null),
  ('cl-lamincardsadv-141', 'cl-lamincardsadv', '141', 141, 'Regirock', 'Pokémon', true, null),
  ('cl-lamincardsadv-142', 'cl-lamincardsadv', '142', 142, 'Regice', 'Pokémon', true, null),
  ('cl-lamincardsadv-143', 'cl-lamincardsadv', '143', 143, 'Registeel', 'Pokémon', true, null),
  ('cl-lamincardsadv-144', 'cl-lamincardsadv', '144', 144, 'Latias', 'Pokémon', true, null),
  ('cl-lamincardsadv-145', 'cl-lamincardsadv', '145', 145, 'Latios', 'Pokémon', true, null),
  ('cl-lamincardsadv-146', 'cl-lamincardsadv', '146', 146, 'Kyogre', 'Pokémon', true, null),
  ('cl-lamincardsadv-147', 'cl-lamincardsadv', '147', 147, 'Groudon', 'Pokémon', true, null),
  ('cl-lamincardsadv-148', 'cl-lamincardsadv', '148', 148, 'Rayquaza', 'Pokémon', true, null),
  ('cl-lamincardsadv-149', 'cl-lamincardsadv', '149', 149, 'Miaouss', 'Pokémon', true, null),
  ('cl-lamincardsadv-150', 'cl-lamincardsadv', '150', 150, 'Pokédex', null, true, null);
