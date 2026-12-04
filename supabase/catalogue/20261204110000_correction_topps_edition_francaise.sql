-- =====================================================================
-- Catalogue maison — correction de Topps : l'édition française.
--
-- À exécuter UNE SEULE FOIS dans l'éditeur SQL de Supabase, après
-- 20261130003000_topps.sql. Tout le fichier passe d'un bloc (begin … commit) :
-- une deuxième exécution est refusée (cartes déjà ajoutées) sans rien changer.
--
-- Constat de l'utilisateur sur ses cartes (04/12/2026) : seulement 11 cartes
-- « Heroes & Villains », dans un autre ordre ; pas de cartes épisode EP ;
-- 27 cartes « Snap ». L'extension du 30/11/2026 suivait les séries 1 à 3
-- américaines, or l'édition française est faite de trois séries européennes.
--
-- Sources (lues le 04/12/2026) :
-- - ZunderTCG (boutique française), pages « Topps série 1 », « Topps série 2 »
--   et « Topps série 3 » (photos des cartes françaises) : contenu des trois
--   séries et noms imprimés des cartes HV, OR et Snap ;
-- - Bulbapedia, « Pokémon Trading Cards series 2 » : la série 2 européenne
--   (sceau Nintendo rond) réunit les Pokémon 77 à 151 et les épisodes des
--   Îles Orange OR1 à OR19, sans cartes épisode EP ;
-- - Bulbapedia, « Pokémon Johto Series 3 » : série faite hors des
--   États-Unis (mai 2001), imprimée en anglais, français, allemand et
--   italien, 70 cartes (30 Pokémon, 27 Snaps, 6 Heroes & Villains, 6 puzzles,
--   une liste de contrôle) ; titres anglais des Snaps ;
-- - Elite Fourum, « Topps Collecting Guide » : HV6 à HV11 de la Johto série 3
--   et titres anglais des cartes OR ;
-- - Poképédia, « Liste des Pokémon dans l'ordre du Pokédex National » : noms
--   des Pokémon de Johto.
--
-- Édition française (260 cartes) : série 1 (1999 : Pokémon 1 à 76, TV1 à
-- TV13, liste), série 2 (2000 : Pokémon 77 à 151, HV1 à HV5, OR1 à OR19,
-- liste), Johto série 3 (2001 : Pokémon de Johto 152 à 249, numéros du
-- Pokédex imprimés sur les cartes d'après l'utilisateur, Snap01 à Snap27,
-- HV6 à HV11, puzzles P01 à P06, liste).
-- Écart : pour HV1 à HV5, Bulbapedia donne les cartes américaines (Sacha,
-- Jessie, Todd, James, Cassidy) ; ZunderTCG, suivi ici, donne Sacha, Jessie,
-- James, Ondine, Pierre.
--
-- Choix de Cartilou (décisions du 04/12/2026) : une seule extension « Topps »
-- pour toute l'édition française ; noms des cartes HV, OR et Snap repris de
-- ZunderTCG, fautes de frappe évidentes corrigées (notées sur la carte) ;
-- les Pokémon gardent leur nom officiel. Numéros des Snaps : « Snap01 » à
-- « Snap27 » (comme Bulbapedia). Versions : normale et reverse (brillante
-- argentée) pour toutes.
-- Changements :
-- - retirées : EP1 à EP25 et HV12 à HV17 (absentes de l'édition française) ;
-- - renommées : HV1 à HV11, OR1 à OR19, liste CL3 (Johto série 3) ;
-- - ajoutées : 30 Pokémon de Johto, 27 Snaps ;
-- - notes mises à jour (Pokémon 77 à 151, puzzles, listes, extension) ;
-- - ordre de la grille refait : Pokémon (1 à 249), TV, HV, OR, Snaps,
--   puzzles, listes.
-- Non vérifié : noms imprimés des Pokémon de Johto (ZunderTCG écrit
-- « Kaimins », « Simularbe », « Snubull » : fautes du site ou des cartes ?),
-- titres des puzzles (traduits par Cartilou), contenu exact des listes.
--
-- Licence de ces données : CC BY-NC-SA 3.0 (voir supabase/catalogue/LISEZMOI.md).
-- =====================================================================

begin;

-- 1. Cartes absentes de l'édition française.
delete from cartilou.cartes_maison
where extension_id = 'cl-topps'
  and (numero like 'EP%' or numero in ('HV12', 'HV13', 'HV14', 'HV15', 'HV16', 'HV17'));

-- 2. Heroes & Villains, d'après ZunderTCG.
update cartilou.cartes_maison set nom = 'Sacha', categorie = null, note = 'Carte « Heroes & Villains ». Série 2 européenne (2000) de Topps, d''après ZunderTCG, « Topps série 2 » (Bulbapedia donne les HV1 à HV5 américaines : Sacha, Jessie, Todd, James, Cassidy).' where id = 'cl-topps-HV1';
update cartilou.cartes_maison set nom = 'Jessie', categorie = null, note = 'Carte « Heroes & Villains ». Série 2 européenne (2000) de Topps, d''après ZunderTCG, « Topps série 2 » (Bulbapedia donne les HV1 à HV5 américaines : Sacha, Jessie, Todd, James, Cassidy).' where id = 'cl-topps-HV2';
update cartilou.cartes_maison set nom = 'James', categorie = null, note = 'Carte « Heroes & Villains ». Série 2 européenne (2000) de Topps, d''après ZunderTCG, « Topps série 2 » (Bulbapedia donne les HV1 à HV5 américaines : Sacha, Jessie, Todd, James, Cassidy).' where id = 'cl-topps-HV3';
update cartilou.cartes_maison set nom = 'Ondine', categorie = null, note = 'Carte « Heroes & Villains ». Série 2 européenne (2000) de Topps, d''après ZunderTCG, « Topps série 2 » (Bulbapedia donne les HV1 à HV5 américaines : Sacha, Jessie, Todd, James, Cassidy).' where id = 'cl-topps-HV4';
update cartilou.cartes_maison set nom = 'Pierre', categorie = null, note = 'Carte « Heroes & Villains ». Série 2 européenne (2000) de Topps, d''après ZunderTCG, « Topps série 2 » (Bulbapedia donne les HV1 à HV5 américaines : Sacha, Jessie, Todd, James, Cassidy).' where id = 'cl-topps-HV5';
update cartilou.cartes_maison set nom = 'Butch', categorie = null, note = 'Carte « Heroes & Villains ». Johto série 3 européenne (2001) de Topps, d''après ZunderTCG, « Topps série 3 » et Elite Fourum. Nom anglais : « Butch ».' where id = 'cl-topps-HV6';
update cartilou.cartes_maison set nom = 'Jacky Léon', categorie = null, note = 'Carte « Heroes & Villains ». Johto série 3 européenne (2001) de Topps, d''après ZunderTCG, « Topps série 3 » et Elite Fourum. Nom anglais : « Tracey Sketchit ».' where id = 'cl-topps-HV7';
update cartilou.cartes_maison set nom = 'Professeur Chen', categorie = null, note = 'Carte « Heroes & Villains ». Johto série 3 européenne (2001) de Topps, d''après ZunderTCG, « Topps série 3 » et Elite Fourum. Nom anglais : « Professor Oak ». « Professeur chen » chez ZunderTCG (majuscule corrigée par Cartilou).' where id = 'cl-topps-HV8';
update cartilou.cartes_maison set nom = 'Marill', categorie = null, note = 'Carte « Heroes & Villains ». Johto série 3 européenne (2001) de Topps, d''après ZunderTCG, « Topps série 3 » et Elite Fourum. Nom anglais : « Marill ».' where id = 'cl-topps-HV9';
update cartilou.cartes_maison set nom = 'L''infirmière Joy', categorie = null, note = 'Carte « Heroes & Villains ». Johto série 3 européenne (2001) de Topps, d''après ZunderTCG, « Topps série 3 » et Elite Fourum. Nom anglais : « Nurse Joy ». « L''infirmère Joy » chez ZunderTCG (faute de frappe corrigée par Cartilou).' where id = 'cl-topps-HV10';
update cartilou.cartes_maison set nom = 'L''officier de police K-you', categorie = null, note = 'Carte « Heroes & Villains ». Johto série 3 européenne (2001) de Topps, d''après ZunderTCG, « Topps série 3 » et Elite Fourum. Nom anglais : « Officer Jenny ». Nom repris tel quel de ZunderTCG, à vérifier sur la carte.' where id = 'cl-topps-HV11';

-- 3. Épisodes des Îles Orange : titres imprimés, d'après ZunderTCG.
update cartilou.cartes_maison set nom = 'Les Lokhlass Perdus', note = 'Carte épisode des Îles Orange. Série 2 européenne de Topps (2000) ; série 3 aux États-Unis, d''après Bulbapedia. Titre imprimé d''après ZunderTCG ; titre anglais : « The Lost Lapras ».' where id = 'cl-topps-OR1';
update cartilou.cartes_maison set nom = 'Un concours D''adresse', note = 'Carte épisode des Îles Orange. Série 2 européenne de Topps (2000) ; série 3 aux États-Unis, d''après Bulbapedia. Titre imprimé d''après ZunderTCG ; titre anglais : « Fit to Be Tied ».' where id = 'cl-topps-OR2';
update cartilou.cartes_maison set nom = 'La Révolte de Pikachu', note = 'Carte épisode des Îles Orange. Série 2 européenne de Topps (2000) ; série 3 aux États-Unis, d''après Bulbapedia. Titre imprimé d''après ZunderTCG ; titre anglais : « Pikachu Re-Volts ».' where id = 'cl-topps-OR3';
update cartilou.cartes_maison set nom = 'L''Onix de cristal', note = 'Carte épisode des Îles Orange. Série 2 européenne de Topps (2000) ; série 3 aux États-Unis, d''après Bulbapedia. Titre imprimé d''après ZunderTCG ; titre anglais : « The Crystal Onix ». « l''Onix de cristal » chez ZunderTCG (majuscule corrigée par Cartilou).' where id = 'cl-topps-OR4';
update cartilou.cartes_maison set nom = 'La vie en Rose', note = 'Carte épisode des Îles Orange. Série 2 européenne de Topps (2000) ; série 3 aux États-Unis, d''après Bulbapedia. Titre imprimé d''après ZunderTCG ; titre anglais : « In the Pink ».' where id = 'cl-topps-OR5';
update cartilou.cartes_maison set nom = 'Apparences Trompeuses', note = 'Carte épisode des Îles Orange. Série 2 européenne de Topps (2000) ; série 3 aux États-Unis, d''après Bulbapedia. Titre imprimé d''après ZunderTCG ; titre anglais : « Shell Shock! ». « Apparences Tompeuses » chez ZunderTCG (faute de frappe corrigée par Cartilou).' where id = 'cl-topps-OR6';
update cartilou.cartes_maison set nom = 'Une cure anti-trac', note = 'Carte épisode des Îles Orange. Série 2 européenne de Topps (2000) ; série 3 aux États-Unis, d''après Bulbapedia. Titre imprimé d''après ZunderTCG ; titre anglais : « Stage Fight! ».' where id = 'cl-topps-OR7';
update cartilou.cartes_maison set nom = 'Au revoir, Psykokwak !', note = 'Carte épisode des Îles Orange. Série 2 européenne de Topps (2000) ; série 3 aux États-Unis, d''après Bulbapedia. Titre imprimé d''après ZunderTCG ; titre anglais : « Bye Bye Psyduck ».' where id = 'cl-topps-OR8';
update cartilou.cartes_maison set nom = 'Une Bonne Infirmière', note = 'Carte épisode des Îles Orange. Série 2 européenne de Topps (2000) ; série 3 aux États-Unis, d''après Bulbapedia. Titre imprimé d''après ZunderTCG ; titre anglais : « The Joy of Pokémon ».' where id = 'cl-topps-OR9';
update cartilou.cartes_maison set nom = 'Manœuvre sur l''île Navel', note = 'Carte épisode des Îles Orange. Série 2 européenne de Topps (2000) ; série 3 aux États-Unis, d''après Bulbapedia. Titre imprimé d''après ZunderTCG ; titre anglais : « Navel Maneuvers ».' where id = 'cl-topps-OR10';
update cartilou.cartes_maison set nom = 'Le voleur de Pamplemousses', note = 'Carte épisode des Îles Orange. Série 2 européenne de Topps (2000) ; série 3 aux États-Unis, d''après Bulbapedia. Titre imprimé d''après ZunderTCG ; titre anglais : « Snack Attack ».' where id = 'cl-topps-OR11';
update cartilou.cartes_maison set nom = 'Le Vaisseau des fantômes', note = 'Carte épisode des Îles Orange. Série 2 européenne de Topps (2000) ; série 3 aux États-Unis, d''après Bulbapedia. Titre imprimé d''après ZunderTCG ; titre anglais : « A Shipful of Shivers ».' where id = 'cl-topps-OR12';
update cartilou.cartes_maison set nom = 'Vive le Miaouss !', note = 'Carte épisode des Îles Orange. Série 2 européenne de Topps (2000) ; série 3 aux États-Unis, d''après Bulbapedia. Titre imprimé d''après ZunderTCG ; titre anglais : « Meowth Rules! ».' where id = 'cl-topps-OR13';
update cartilou.cartes_maison set nom = 'Drôle de coupe Cheveux', note = 'Carte épisode des Îles Orange. Série 2 européenne de Topps (2000) ; série 3 aux États-Unis, d''après Bulbapedia. Titre imprimé d''après ZunderTCG ; titre anglais : « Tracey Gets Bugged ».' where id = 'cl-topps-OR14';
update cartilou.cartes_maison set nom = 'Un jour de repos mouvementé', note = 'Carte épisode des Îles Orange. Série 2 européenne de Topps (2000) ; série 3 aux États-Unis, d''après Bulbapedia. Titre imprimé d''après ZunderTCG ; titre anglais : « A Way Off Day Off ».' where id = 'cl-topps-OR15';
update cartilou.cartes_maison set nom = 'Le match de l''île Mandarin', note = 'Carte épisode des Îles Orange. Série 2 européenne de Topps (2000) ; série 3 aux États-Unis, d''après Bulbapedia. Titre imprimé d''après ZunderTCG ; titre anglais : « The Mandarin Island Miss Match ».' where id = 'cl-topps-OR16';
update cartilou.cartes_maison set nom = 'Où es-tu Pokémon ?', note = 'Carte épisode des Îles Orange. Série 2 européenne de Topps (2000) ; série 3 aux États-Unis, d''après Bulbapedia. Titre imprimé d''après ZunderTCG ; titre anglais : « Wherefore Art Thou, Pokémon? ». « Où est-tu Pokémon ? » chez ZunderTCG (faute corrigée par Cartilou).' where id = 'cl-topps-OR17';
update cartilou.cartes_maison set nom = 'Filez, petits Pokémon', note = 'Carte épisode des Îles Orange. Série 2 européenne de Topps (2000) ; série 3 aux États-Unis, d''après Bulbapedia. Titre imprimé d''après ZunderTCG ; titre anglais : « Git Along, Little Pokémon ».' where id = 'cl-topps-OR18';
update cartilou.cartes_maison set nom = 'La Menace mystérieuse', note = 'Carte épisode des Îles Orange. Série 2 européenne de Topps (2000) ; série 3 aux États-Unis, d''après Bulbapedia. Titre imprimé d''après ZunderTCG ; titre anglais : « The Mystery Menace ».' where id = 'cl-topps-OR19';

-- 4. Notes des Pokémon 1 à 151.
update cartilou.cartes_maison
set note = 'Série 1 de Topps (1999), en Europe comme aux États-Unis, d''après Bulbapedia et ZunderTCG.'
where extension_id = 'cl-topps' and numero ~ '^[0-9]+$' and numero::integer between 1 and 76;
update cartilou.cartes_maison
set note = 'Série 2 européenne de Topps (2000), d''après Bulbapedia et ZunderTCG ; série 2 aux États-Unis.'
where extension_id = 'cl-topps' and numero ~ '^[0-9]+$' and numero::integer between 77 and 117;
update cartilou.cartes_maison
set note = 'Série 2 européenne de Topps (2000), d''après Bulbapedia et ZunderTCG ; série 3 aux États-Unis.'
where extension_id = 'cl-topps' and numero ~ '^[0-9]+$' and numero::integer between 118 and 151;

-- 5. Puzzles (présents dans l'édition française : Johto série 3) et listes.
update cartilou.cartes_maison
set note = replace(replace(note,
      'Série 3 de Topps aux États-Unis (2000), d''après Bulbapedia.',
      'Johto série 3 européenne de Topps (2001), d''après Bulbapedia et ZunderTCG (numéro imprimé « P01 of 6 »…) ; série 3 aux États-Unis.'),
    'présence dans l''édition française non vérifiée.',
    'présent dans l''édition française (cartes de l''utilisateur).')
where extension_id = 'cl-topps' and numero like 'P0%';
update cartilou.cartes_maison
set note = 'Liste de contrôle de la série 1 (1999), d''après Bulbapedia et ZunderTCG ; pas de numéro connu, « CL1 » mis par Cartilou.'
where id = 'cl-topps-CL1';
update cartilou.cartes_maison
set note = 'Liste de contrôle de la série 2 européenne (2000), d''après ZunderTCG ; pas de numéro connu, « CL2 » mis par Cartilou.'
where id = 'cl-topps-CL2';
update cartilou.cartes_maison
set nom = 'Liste de contrôle (Johto série 3)',
    note = 'Liste de contrôle de la Johto série 3 européenne (2001), d''après Bulbapedia et ZunderTCG ; « CL3 » mis par Cartilou.'
where id = 'cl-topps-CL3';

-- 6. Les 30 Pokémon de Johto (ordre provisoire, refait à l'étape 8).
insert into cartilou.cartes_maison
  (id, extension_id, numero, ordre, nom, categorie, version_normale, version_reverse, note)
values
  ('cl-topps-152', 'cl-topps', '152', 1000, 'Germignon', 'Pokémon', true, true, 'Johto série 3 européenne de Topps (2001), d''après Bulbapedia et ZunderTCG ; même carte que la Johto série 1 américaine, au sceau Nintendo rond. Numéro du Pokédex imprimé sur la carte.'),
  ('cl-topps-155', 'cl-topps', '155', 1001, 'Héricendre', 'Pokémon', true, true, 'Johto série 3 européenne de Topps (2001), d''après Bulbapedia et ZunderTCG ; même carte que la Johto série 1 américaine, au sceau Nintendo rond. Numéro du Pokédex imprimé sur la carte.'),
  ('cl-topps-158', 'cl-topps', '158', 1002, 'Kaiminus', 'Pokémon', true, true, 'Johto série 3 européenne de Topps (2001), d''après Bulbapedia et ZunderTCG ; même carte que la Johto série 1 américaine, au sceau Nintendo rond. Numéro du Pokédex imprimé sur la carte.'),
  ('cl-topps-161', 'cl-topps', '161', 1003, 'Fouinette', 'Pokémon', true, true, 'Johto série 3 européenne de Topps (2001), d''après Bulbapedia et ZunderTCG ; même carte que la Johto série 1 américaine, au sceau Nintendo rond. Numéro du Pokédex imprimé sur la carte.'),
  ('cl-topps-163', 'cl-topps', '163', 1004, 'Hoothoot', 'Pokémon', true, true, 'Johto série 3 européenne de Topps (2001), d''après Bulbapedia et ZunderTCG ; même carte que la Johto série 1 américaine, au sceau Nintendo rond. Numéro du Pokédex imprimé sur la carte.'),
  ('cl-topps-164', 'cl-topps', '164', 1005, 'Noarfang', 'Pokémon', true, true, 'Johto série 3 européenne de Topps (2001), d''après Bulbapedia et ZunderTCG ; même carte que la Johto série 1 américaine, au sceau Nintendo rond. Numéro du Pokédex imprimé sur la carte.'),
  ('cl-topps-165', 'cl-topps', '165', 1006, 'Coxy', 'Pokémon', true, true, 'Johto série 3 européenne de Topps (2001), d''après Bulbapedia et ZunderTCG ; même carte que la Johto série 1 américaine, au sceau Nintendo rond. Numéro du Pokédex imprimé sur la carte.'),
  ('cl-topps-167', 'cl-topps', '167', 1007, 'Mimigal', 'Pokémon', true, true, 'Johto série 3 européenne de Topps (2001), d''après Bulbapedia et ZunderTCG ; même carte que la Johto série 1 américaine, au sceau Nintendo rond. Numéro du Pokédex imprimé sur la carte.'),
  ('cl-topps-175', 'cl-topps', '175', 1008, 'Togepi', 'Pokémon', true, true, 'Johto série 3 européenne de Topps (2001), d''après Bulbapedia et ZunderTCG ; même carte que la Johto série 1 américaine, au sceau Nintendo rond. Numéro du Pokédex imprimé sur la carte.'),
  ('cl-topps-179', 'cl-topps', '179', 1009, 'Wattouat', 'Pokémon', true, true, 'Johto série 3 européenne de Topps (2001), d''après Bulbapedia et ZunderTCG ; même carte que la Johto série 1 américaine, au sceau Nintendo rond. Numéro du Pokédex imprimé sur la carte.'),
  ('cl-topps-182', 'cl-topps', '182', 1010, 'Joliflor', 'Pokémon', true, true, 'Johto série 3 européenne de Topps (2001), d''après Bulbapedia et ZunderTCG ; même carte que la Johto série 1 américaine, au sceau Nintendo rond. Numéro du Pokédex imprimé sur la carte.'),
  ('cl-topps-183', 'cl-topps', '183', 1011, 'Marill', 'Pokémon', true, true, 'Johto série 3 européenne de Topps (2001), d''après Bulbapedia et ZunderTCG ; même carte que la Johto série 1 américaine, au sceau Nintendo rond. Numéro du Pokédex imprimé sur la carte.'),
  ('cl-topps-185', 'cl-topps', '185', 1012, 'Simularbre', 'Pokémon', true, true, 'Johto série 3 européenne de Topps (2001), d''après Bulbapedia et ZunderTCG ; même carte que la Johto série 1 américaine, au sceau Nintendo rond. Numéro du Pokédex imprimé sur la carte.'),
  ('cl-topps-187', 'cl-topps', '187', 1013, 'Granivol', 'Pokémon', true, true, 'Johto série 3 européenne de Topps (2001), d''après Bulbapedia et ZunderTCG ; même carte que la Johto série 1 américaine, au sceau Nintendo rond. Numéro du Pokédex imprimé sur la carte.'),
  ('cl-topps-192', 'cl-topps', '192', 1014, 'Héliatronc', 'Pokémon', true, true, 'Johto série 3 européenne de Topps (2001), d''après Bulbapedia et ZunderTCG ; même carte que la Johto série 1 américaine, au sceau Nintendo rond. Numéro du Pokédex imprimé sur la carte.'),
  ('cl-topps-194', 'cl-topps', '194', 1015, 'Axoloto', 'Pokémon', true, true, 'Johto série 3 européenne de Topps (2001), d''après Bulbapedia et ZunderTCG ; même carte que la Johto série 1 américaine, au sceau Nintendo rond. Numéro du Pokédex imprimé sur la carte.'),
  ('cl-topps-195', 'cl-topps', '195', 1016, 'Maraiste', 'Pokémon', true, true, 'Johto série 3 européenne de Topps (2001), d''après Bulbapedia et ZunderTCG ; même carte que la Johto série 1 américaine, au sceau Nintendo rond. Numéro du Pokédex imprimé sur la carte.'),
  ('cl-topps-202', 'cl-topps', '202', 1017, 'Qulbutoké', 'Pokémon', true, true, 'Johto série 3 européenne de Topps (2001), d''après Bulbapedia et ZunderTCG ; même carte que la Johto série 1 américaine, au sceau Nintendo rond. Numéro du Pokédex imprimé sur la carte.'),
  ('cl-topps-203', 'cl-topps', '203', 1018, 'Girafarig', 'Pokémon', true, true, 'Johto série 3 européenne de Topps (2001), d''après Bulbapedia et ZunderTCG ; même carte que la Johto série 1 américaine, au sceau Nintendo rond. Numéro du Pokédex imprimé sur la carte.'),
  ('cl-topps-204', 'cl-topps', '204', 1019, 'Pomdepik', 'Pokémon', true, true, 'Johto série 3 européenne de Topps (2001), d''après Bulbapedia et ZunderTCG ; même carte que la Johto série 1 américaine, au sceau Nintendo rond. Numéro du Pokédex imprimé sur la carte.'),
  ('cl-topps-207', 'cl-topps', '207', 1020, 'Scorplane', 'Pokémon', true, true, 'Johto série 3 européenne de Topps (2001), d''après Bulbapedia et ZunderTCG ; même carte que la Johto série 1 américaine, au sceau Nintendo rond. Numéro du Pokédex imprimé sur la carte.'),
  ('cl-topps-209', 'cl-topps', '209', 1021, 'Snubbull', 'Pokémon', true, true, 'Johto série 3 européenne de Topps (2001), d''après Bulbapedia et ZunderTCG ; même carte que la Johto série 1 américaine, au sceau Nintendo rond. Numéro du Pokédex imprimé sur la carte.'),
  ('cl-topps-214', 'cl-topps', '214', 1022, 'Scarhino', 'Pokémon', true, true, 'Johto série 3 européenne de Topps (2001), d''après Bulbapedia et ZunderTCG ; même carte que la Johto série 1 américaine, au sceau Nintendo rond. Numéro du Pokédex imprimé sur la carte.'),
  ('cl-topps-217', 'cl-topps', '217', 1023, 'Ursaring', 'Pokémon', true, true, 'Johto série 3 européenne de Topps (2001), d''après Bulbapedia et ZunderTCG ; même carte que la Johto série 1 américaine, au sceau Nintendo rond. Numéro du Pokédex imprimé sur la carte.'),
  ('cl-topps-232', 'cl-topps', '232', 1024, 'Donphan', 'Pokémon', true, true, 'Johto série 3 européenne de Topps (2001), d''après Bulbapedia et ZunderTCG ; même carte que la Johto série 1 américaine, au sceau Nintendo rond. Numéro du Pokédex imprimé sur la carte.'),
  ('cl-topps-234', 'cl-topps', '234', 1025, 'Cerfrousse', 'Pokémon', true, true, 'Johto série 3 européenne de Topps (2001), d''après Bulbapedia et ZunderTCG ; même carte que la Johto série 1 américaine, au sceau Nintendo rond. Numéro du Pokédex imprimé sur la carte.'),
  ('cl-topps-239', 'cl-topps', '239', 1026, 'Élekid', 'Pokémon', true, true, 'Johto série 3 européenne de Topps (2001), d''après Bulbapedia et ZunderTCG ; même carte que la Johto série 1 américaine, au sceau Nintendo rond. Numéro du Pokédex imprimé sur la carte.'),
  ('cl-topps-241', 'cl-topps', '241', 1027, 'Écrémeuh', 'Pokémon', true, true, 'Johto série 3 européenne de Topps (2001), d''après Bulbapedia et ZunderTCG ; même carte que la Johto série 1 américaine, au sceau Nintendo rond. Numéro du Pokédex imprimé sur la carte.'),
  ('cl-topps-242', 'cl-topps', '242', 1028, 'Leuphorie', 'Pokémon', true, true, 'Johto série 3 européenne de Topps (2001), d''après Bulbapedia et ZunderTCG ; même carte que la Johto série 1 américaine, au sceau Nintendo rond. Numéro du Pokédex imprimé sur la carte.'),
  ('cl-topps-249', 'cl-topps', '249', 1029, 'Lugia', 'Pokémon', true, true, 'Johto série 3 européenne de Topps (2001), d''après Bulbapedia et ZunderTCG ; même carte que la Johto série 1 américaine, au sceau Nintendo rond. Numéro du Pokédex imprimé sur la carte.');

-- 7. Les 27 Snaps (ordre provisoire, refait à l'étape 8).
insert into cartilou.cartes_maison
  (id, extension_id, numero, ordre, nom, categorie, version_normale, version_reverse, note)
values
  ('cl-topps-Snap01', 'cl-topps', 'Snap01', 2001, 'L''adorable Kaiminus', null, true, true, 'Carte « Snap » (scène d''un épisode de Johto). Johto série 3 européenne de Topps (2001), d''après Bulbapedia. Titre imprimé d''après ZunderTCG ; titre anglais : « The Lovable Totodile ».'),
  ('cl-topps-Snap02', 'cl-topps', 'Snap02', 2002, 'Amis d''aujourd''hui et d''autrefois', null, true, true, 'Carte « Snap » (scène d''un épisode de Johto). Johto série 3 européenne de Topps (2001), d''après Bulbapedia. Titre imprimé d''après ZunderTCG ; titre anglais : « Old Friends and New ».'),
  ('cl-topps-Snap03', 'cl-topps', 'Snap03', 2003, 'Tout mignon et tout douillet', null, true, true, 'Carte « Snap » (scène d''un épisode de Johto). Johto série 3 européenne de Topps (2001), d''après Bulbapedia. Titre imprimé d''après ZunderTCG ; titre anglais : « Cute and Snuggly ».'),
  ('cl-topps-Snap04', 'cl-topps', 'Snap04', 2004, 'Le défi de la Germignon', null, true, true, 'Carte « Snap » (scène d''un épisode de Johto). Johto série 3 européenne de Topps (2001), d''après Bulbapedia. Titre imprimé d''après ZunderTCG ; titre anglais : « Chikorita Challenge! ». « Le défi de la Gemignon » chez ZunderTCG (faute de frappe corrigée par Cartilou).'),
  ('cl-topps-Snap05', 'cl-topps', 'Snap05', 2005, 'Une équipe Irrépressible !', null, true, true, 'Carte « Snap » (scène d''un épisode de Johto). Johto série 3 européenne de Topps (2001), d''après Bulbapedia. Titre imprimé d''après ZunderTCG ; titre anglais : « Unstoppable Team! ».'),
  ('cl-topps-Snap06', 'cl-topps', 'Snap06', 2006, 'Scarhino contre Scarabrute !', null, true, true, 'Carte « Snap » (scène d''un épisode de Johto). Johto série 3 européenne de Topps (2001), d''après Bulbapedia. Titre imprimé d''après ZunderTCG ; titre anglais : « Heracross vs. Pinsir! ».'),
  ('cl-topps-Snap07', 'cl-topps', 'Snap07', 2007, 'Scarhino contre Meca Scarabrute !', null, true, true, 'Carte « Snap » (scène d''un épisode de Johto). Johto série 3 européenne de Topps (2001), d''après Bulbapedia. Titre imprimé d''après ZunderTCG ; titre anglais : « Heracross vs. Mecha Pinsir! ».'),
  ('cl-topps-Snap08', 'cl-topps', 'Snap08', 2008, 'Est-ce un Donphan ?', null, true, true, 'Carte « Snap » (scène d''un épisode de Johto). Johto série 3 européenne de Topps (2001), d''après Bulbapedia. Titre imprimé d''après ZunderTCG ; titre anglais : « Is It a Donphan? ».'),
  ('cl-topps-Snap09', 'cl-topps', 'Snap09', 2009, 'Le Troupeau de Donphan', null, true, true, 'Carte « Snap » (scène d''un épisode de Johto). Johto série 3 européenne de Topps (2001), d''après Bulbapedia. Titre imprimé d''après ZunderTCG ; titre anglais : « The Donphan Herd ».'),
  ('cl-topps-Snap10', 'cl-topps', 'Snap10', 2010, 'Le Hoothoot joue à cache-cache', null, true, true, 'Carte « Snap » (scène d''un épisode de Johto). Johto série 3 européenne de Topps (2001), d''après Bulbapedia. Titre imprimé d''après ZunderTCG ; titre anglais : « Hoothoot Hide and Seek ».'),
  ('cl-topps-Snap11', 'cl-topps', 'Snap11', 2011, 'Le Hoothoot à la Rescousse !', null, true, true, 'Carte « Snap » (scène d''un épisode de Johto). Johto série 3 européenne de Topps (2001), d''après Bulbapedia. Titre imprimé d''après ZunderTCG ; titre anglais : « Hoothoot Saves the Day! ».'),
  ('cl-topps-Snap12', 'cl-topps', 'Snap12', 2012, 'L''attaque groupée de joliflor !', null, true, true, 'Carte « Snap » (scène d''un épisode de Johto). Johto série 3 européenne de Topps (2001), d''après Bulbapedia. Titre imprimé d''après ZunderTCG ; titre anglais : « Joint Bellossom Attack! ».'),
  ('cl-topps-Snap13', 'cl-topps', 'Snap13', 2013, 'Le pikachu entre dans la danse !', null, true, true, 'Carte « Snap » (scène d''un épisode de Johto). Johto série 3 européenne de Topps (2001), d''après Bulbapedia. Titre imprimé d''après ZunderTCG ; titre anglais : « Guest Dancer: Pikachu! ».'),
  ('cl-topps-Snap14', 'cl-topps', 'Snap14', 2014, 'Bonjour Mimigal !', null, true, true, 'Carte « Snap » (scène d''un épisode de Johto). Johto série 3 européenne de Topps (2001), d''après Bulbapedia. Titre imprimé d''après ZunderTCG ; titre anglais : « Hello Spinarak! ».'),
  ('cl-topps-Snap15', 'cl-topps', 'Snap15', 2015, 'Tissage d''une toile contre les voleurs', null, true, true, 'Carte « Snap » (scène d''un épisode de Johto). Johto série 3 européenne de Topps (2001), d''après Bulbapedia. Titre imprimé d''après ZunderTCG ; titre anglais : « Spinning a Web for Thieves ».'),
  ('cl-topps-Snap16', 'cl-topps', 'Snap16', 2016, 'Le problème de Snubbull', null, true, true, 'Carte « Snap » (scène d''un épisode de Johto). Johto série 3 européenne de Topps (2001), d''après Bulbapedia. Titre imprimé d''après ZunderTCG ; titre anglais : « Snubbull Trouble ». « Le problème de Snubull » chez ZunderTCG (faute de frappe corrigée par Cartilou).'),
  ('cl-topps-Snap17', 'cl-topps', 'Snap17', 2017, 'Combattant féroce', null, true, true, 'Carte « Snap » (scène d''un épisode de Johto). Johto série 3 européenne de Topps (2001), d''après Bulbapedia. Titre imprimé d''après ZunderTCG ; titre anglais : « Ferocious Fighter ».'),
  ('cl-topps-Snap18', 'cl-topps', 'Snap18', 2018, 'Débandade de Cerfrousse !', null, true, true, 'Carte « Snap » (scène d''un épisode de Johto). Johto série 3 européenne de Topps (2001), d''après Bulbapedia. Titre imprimé d''après ZunderTCG ; titre anglais : « Stantler Stampede! ».'),
  ('cl-topps-Snap19', 'cl-topps', 'Snap19', 2019, 'A la rescousse de Cerfrousse !', null, true, true, 'Carte « Snap » (scène d''un épisode de Johto). Johto série 3 européenne de Topps (2001), d''après Bulbapedia. Titre imprimé d''après ZunderTCG ; titre anglais : « Stantler Rescue! ».'),
  ('cl-topps-Snap20', 'cl-topps', 'Snap20', 2020, 'Maraiste en vue !', null, true, true, 'Carte « Snap » (scène d''un épisode de Johto). Johto série 3 européenne de Topps (2001), d''après Bulbapedia. Titre imprimé d''après ZunderTCG ; titre anglais : « Quagsire Sighting! ».'),
  ('cl-topps-Snap21', 'cl-topps', 'Snap21', 2021, 'La capture du Maraiste !', null, true, true, 'Carte « Snap » (scène d''un épisode de Johto). Johto série 3 européenne de Topps (2001), d''après Bulbapedia. Titre imprimé d''après ZunderTCG ; titre anglais : « Captured Quagsire! ».'),
  ('cl-topps-Snap22', 'cl-topps', 'Snap22', 2022, 'Six Coxy', null, true, true, 'Carte « Snap » (scène d''un épisode de Johto). Johto série 3 européenne de Topps (2001), d''après Bulbapedia. Titre imprimé d''après ZunderTCG ; titre anglais : « Ledyba Times Six! ».'),
  ('cl-topps-Snap23', 'cl-topps', 'Snap23', 2023, 'Capture des Coxy !', null, true, true, 'Carte « Snap » (scène d''un épisode de Johto). Johto série 3 européenne de Topps (2001), d''après Bulbapedia. Titre imprimé d''après ZunderTCG ; titre anglais : « Ledyba Capture! ».'),
  ('cl-topps-Snap24', 'cl-topps', 'Snap24', 2024, 'Bataille contre des Coxy forcenés', null, true, true, 'Carte « Snap » (scène d''un épisode de Johto). Johto série 3 européenne de Topps (2001), d''après Bulbapedia. Titre imprimé d''après ZunderTCG ; titre anglais : « Fighting Mad Ledyba! ».'),
  ('cl-topps-Snap25', 'cl-topps', 'Snap25', 2025, 'L''infirmière Leuphorie !', null, true, true, 'Carte « Snap » (scène d''un épisode de Johto). Johto série 3 européenne de Topps (2001), d''après Bulbapedia. Titre imprimé d''après ZunderTCG ; titre anglais : « Nurse Blissey! ».'),
  ('cl-topps-Snap26', 'cl-topps', 'Snap26', 2026, 'L''examen médical', null, true, true, 'Carte « Snap » (scène d''un épisode de Johto). Johto série 3 européenne de Topps (2001), d''après Bulbapedia. Titre imprimé d''après ZunderTCG ; titre anglais : « Doctor''s Examination ».'),
  ('cl-topps-Snap27', 'cl-topps', 'Snap27', 2027, 'La surprise de la Leuphorie !', null, true, true, 'Carte « Snap » (scène d''un épisode de Johto). Johto série 3 européenne de Topps (2001), d''après Bulbapedia. Titre imprimé d''après ZunderTCG ; titre anglais : « Blissey Surprise! ».');

-- 8. Ordre de la grille : Pokémon (1 à 249), TV, HV, OR, Snaps, puzzles,
-- listes. En deux temps, l'ordre devant rester unique dans l'extension.
update cartilou.cartes_maison set ordre = ordre + 100000 where extension_id = 'cl-topps';
with rang as (
  select id,
         row_number() over (order by
           case when numero ~ '^[0-9]+$' then 0
                when numero like 'TV%' then 1
                when numero like 'HV%' then 2
                when numero like 'OR%' then 3
                when numero like 'Snap%' then 4
                when numero like 'P0%' then 5
                else 6 end,
           coalesce(nullif(regexp_replace(numero, '[^0-9]', '', 'g'), ''), '0')::integer) as n
  from cartilou.cartes_maison
  where extension_id = 'cl-topps'
)
update cartilou.cartes_maison as carte
set ordre = rang.n
from rang
where carte.id = rang.id;

-- 9. L'extension.
update cartilou.extensions_maison
set sources = 'ZunderTCG, « Topps série 1 », « Topps série 2 », « Topps série 3 » ; Bulbapedia, « Topps », « Pokémon Trading Cards series 1 », « … series 2 », « … series 3 », « Pokémon Johto Series 3 », « List of French Pokémon names » (CC BY-NC-SA 2.5) ; Elite Fourum, « Topps Collecting Guide » ; Poképédia, « Cartes à collectionner Topps » (page de travail), « Liste des Pokémon dans l''ordre du Pokédex National », pages des personnages et des épisodes (CC BY-NC-SA 3.0)',
    note = 'Cartes à collectionner de Topps tirées du dessin animé (ni jouables ni du JCC), édition française : les trois séries européennes réunies — série 1 (1999 : Pokémon 1 à 76, personnages TV1 à TV13), série 2 (2000 : Pokémon 77 à 151, Heroes & Villains HV1 à HV5, épisodes des Îles Orange OR1 à OR19) et Johto série 3 (2001, Europe seulement : 30 Pokémon de Johto, numérotés comme le Pokédex de 152 à 249, 27 Snaps, HV6 à HV11, 6 puzzles) —, plus une liste de contrôle par série : 260 cartes. Sortie en France en 1999 d''après Poképédia (jour inconnu : 1er janvier mis par convention). Versions : normale et brillante argentée (reverse) ; pas de brillante arc-en-ciel en Europe d''après Bulbapedia.'
where id = 'cl-topps';

commit;

-- Vérification : 181 Pokémon, 13 TV, 11 HV, 19 OR, 27 Snaps, 6 puzzles,
-- 3 listes, soit 260 cartes.
select case when numero ~ '^[0-9]+$' then 'Pokémon'
            when numero like 'Snap%' then 'Snap'
            when numero like 'P0%' then 'Puzzle'
            else left(numero, 2) end as genre,
       count(*) as cartes
from cartilou.cartes_maison
where extension_id = 'cl-topps'
group by 1
order by min(ordre);
