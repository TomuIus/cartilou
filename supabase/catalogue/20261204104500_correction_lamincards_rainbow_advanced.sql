-- =====================================================================
-- Catalogue maison — correction de Lamincards Rainbow Advanced : carte n° 1.
--
-- À exécuter UNE SEULE FOIS dans l'éditeur SQL de Supabase, après
-- 20261130002600_lamincards_rainbow_advanced.sql.
--
-- Vérifié par l'utilisateur sur sa carte (04/12/2026) : le n° 1 de l'édition
-- française est « Sacha, Pierre et Flora », comme chez PokéCardex et dans la
-- série italienne Vertical Advanced, et non « Bulbizarre » (liste de
-- Bulbapedia, suivie jusqu'ici).
--
-- Licence de ces données : CC BY-NC-SA 3.0 (voir supabase/catalogue/LISEZMOI.md).
-- =====================================================================

update cartilou.cartes_maison
set nom = 'Sacha, Pierre et Flora',
    categorie = null,
    note = 'Vérifié sur la carte française (04/12/2026). Bulbapedia donne « Bulbasaur » à ce numéro ; PokéCardex et la série italienne Vertical Advanced, « Sacha, Pierre et Flora ».'
where id = 'cl-lamincardsadv-1';

-- Vérification : une ligne, avec le nouveau nom.
select id, numero, nom, categorie
from cartilou.cartes_maison
where id = 'cl-lamincardsadv-1';
