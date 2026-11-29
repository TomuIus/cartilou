-- =====================================================================
-- Cartilou — le catalogue maison : extensions et cartes que TCGdex n'a
-- pas (World Championship, Divers, Mon Premier Combat, Jumbo…).
-- Décisions du 29/11/2026 (voir le journal des décisions du projet).
--
-- À exécuter UNE SEULE FOIS dans l'éditeur SQL de Supabase
-- (tableau de bord > SQL Editor), APRÈS 20261126171500_collection_initiale.sql.
--
-- APRÈS l'exécution, une seule fois aussi : s'ajouter aux administrateurs
-- (seuls les administrateurs peuvent modifier le catalogue maison), avec
-- sa propre adresse e-mail à la place de VOTRE_ADRESSE :
--
--   insert into cartilou.administrateurs (utilisateur_id)
--   select id from auth.users where email = 'VOTRE_ADRESSE';
--
-- (Cette ligne n'est pas exécutée ici : l'adresse n'a pas à figurer dans
-- le dépôt public.)
--
-- Le contenu du catalogue (extensions, cartes) n'est pas dans ce fichier :
-- il est dans les fichiers de supabase/catalogue/, à exécuter ensuite.
--
-- Licence : AGPL-3.0 (voir le fichier LICENSE à la racine du dépôt).
-- =====================================================================


-- ---------------------------------------------------------------------
-- 1. Les administrateurs : les comptes qui peuvent modifier le catalogue
--    maison (décision du 29/11/2026, option B). On s'y ajoute à la main,
--    dans l'éditeur SQL (voir l'en-tête).
--
-- Chacun ne peut voir que sa propre ligne : assez pour savoir si l'on est
-- administrateur, sans voir les autres.
-- ---------------------------------------------------------------------
create table cartilou.administrateurs (
  utilisateur_id  uuid        primary key
                              references auth.users (id) on delete cascade,
  ajoute_le       timestamptz not null default now()
);

grant select on cartilou.administrateurs to authenticated;

alter table cartilou.administrateurs enable row level security;

create policy "Savoir si l'on est administrateur"
  on cartilou.administrateurs for select to authenticated
  using ((select auth.uid()) = utilisateur_id);

-- Vrai si la personne connectée est administrateur. Utilisée par les
-- règles de sécurité ci-dessous (tables et images).
-- « security invoker » : la fonction s'exécute avec les droits de la
-- personne connectée, donc à travers la règle juste au-dessus.
create function cartilou.est_administrateur()
  returns boolean
  language sql
  stable
  security invoker
  set search_path = ''
as $$
  select exists (
    select 1 from cartilou.administrateurs
    where utilisateur_id = (select auth.uid())
  );
$$;


-- ---------------------------------------------------------------------
-- 2. Les extensions maison.
--
-- Identifiant : « cl- » puis un nom court (« cl-calendrier2024 »), pour ne
-- jamais se confondre avec un identifiant TCGdex (décision du 29/11/2026).
-- Il ne doit plus changer une fois des cartes ajoutées à une collection.
-- ---------------------------------------------------------------------
create table cartilou.extensions_maison (
  id             text        primary key
                             check (id ~ '^cl-[a-z0-9][a-z0-9.]*$'),
  -- Le bloc de la liste des séries où ranger l'extension : identifiant
  -- d'un bloc du bas (« divers », « worlds », « kits », « jumbo »…) ou
  -- d'une série TCGdex (« sv »…). Voir data/catalogue/Classement.kt.
  bloc           text        not null,
  -- L'extension qui la précède dans le temps, dans ce bloc (de TCGdex ou
  -- maison). Vide, ou absente du bloc : elle devient la plus récente.
  apres          text,
  nom            text        not null,
  date_sortie    date,
  -- Le total imprimé sur les cartes (le « 102 » de « 10/102 »), s'il existe.
  total_imprime  integer     check (total_imprime > 0),
  -- Langue des cartes : « fr », ou « en » pour des cartes jamais sorties en français.
  langue         text        not null default 'fr' check (langue in ('fr', 'en')),
  -- Chemin du logo dans l'espace de stockage « catalogue-maison », s'il y en a un.
  logo           text,
  -- D'où viennent les données : obligatoire, leur licence (CC BY-NC-SA)
  -- demande de citer la source.
  sources        text        not null,
  note           text,
  ajoutee_le     timestamptz not null default now(),
  modifiee_le    timestamptz not null default now()
);


-- ---------------------------------------------------------------------
-- 3. Les cartes maison : les mêmes informations qu'une fiche TCGdex, plus
--    une note libre (décision du 29/11/2026, option C).
--
-- Identifiant : celui de l'extension, « - », puis le numéro
-- (« cl-calendrier2024-3 »), comme chez TCGdex ; la contrainte
-- « identifiant_extension_numero » le vérifie.
-- ---------------------------------------------------------------------
create table cartilou.cartes_maison (
  id                        text        primary key,
  extension_id              text        not null
                                        references cartilou.extensions_maison (id)
                                        on update restrict on delete restrict,
  numero                    text        not null check (numero ~ '^\S+$'),
  -- Ordre d'affichage dans l'extension (1, 2, 3…).
  ordre                     integer     not null,
  nom                       text        not null,
  -- Chemin de l'image dans l'espace de stockage « catalogue-maison »
  -- (« cl-calendrier2024/3.webp »), s'il y en a une.
  image                     text,
  rarete                    text,
  categorie                 text        check (categorie in ('Pokémon', 'Dresseur', 'Énergie')),
  illustrateur              text,
  -- Les versions qui existent pour cette carte (comme chez TCGdex).
  version_normale           boolean     not null default false,
  version_reverse           boolean     not null default false,
  version_holo              boolean     not null default false,
  version_premiere_edition  boolean     not null default false,
  note                      text,
  ajoutee_le                timestamptz not null default now(),
  modifiee_le               timestamptz not null default now(),
  constraint identifiant_extension_numero check (id = extension_id || '-' || numero),
  constraint ordre_unique_dans_extension unique (extension_id, ordre)
);


-- ---------------------------------------------------------------------
-- 4. Les extensions avec leur nombre de cartes, pour les listes de
--    l'appli (« 3 / 8 cartes ») sans lire toutes les cartes.
-- « security_invoker » : la vue applique les règles de sécurité de la
-- personne connectée.
-- ---------------------------------------------------------------------
create view cartilou.extensions_maison_resume
  with (security_invoker = true)
as
  select
    e.*,
    (select count(*) from cartilou.cartes_maison c where c.extension_id = e.id)::integer
      as nombre_cartes
  from cartilou.extensions_maison e;


-- ---------------------------------------------------------------------
-- 5. Dates de modification tenues à jour (même fonction que pour la
--    collection).
-- ---------------------------------------------------------------------
create trigger extensions_maison_modifiee_le
  before update on cartilou.extensions_maison
  for each row execute function cartilou.maj_modifiee_le();

create trigger cartes_maison_modifiee_le
  before update on cartilou.cartes_maison
  for each row execute function cartilou.maj_modifiee_le();


-- ---------------------------------------------------------------------
-- 6. Accès depuis l'API et sécurité ligne par ligne : tous les comptes
--    connectés lisent le catalogue maison ; seuls les administrateurs le
--    modifient. Rien pour « anon » (visiteur non connecté), comme pour la
--    collection. Les fichiers de supabase/catalogue/, exécutés dans
--    l'éditeur SQL, ne passent pas par ces règles.
-- ---------------------------------------------------------------------
grant select on cartilou.extensions_maison_resume to authenticated;
grant select, insert, update, delete on cartilou.extensions_maison to authenticated;
grant select, insert, update, delete on cartilou.cartes_maison to authenticated;

alter table cartilou.extensions_maison enable row level security;
alter table cartilou.cartes_maison enable row level security;

create policy "Voir les extensions maison"
  on cartilou.extensions_maison for select to authenticated
  using (true);

create policy "Administrateurs : ajouter des extensions maison"
  on cartilou.extensions_maison for insert to authenticated
  with check ((select cartilou.est_administrateur()));

create policy "Administrateurs : modifier des extensions maison"
  on cartilou.extensions_maison for update to authenticated
  using ((select cartilou.est_administrateur()))
  with check ((select cartilou.est_administrateur()));

create policy "Administrateurs : retirer des extensions maison"
  on cartilou.extensions_maison for delete to authenticated
  using ((select cartilou.est_administrateur()));

create policy "Voir les cartes maison"
  on cartilou.cartes_maison for select to authenticated
  using (true);

create policy "Administrateurs : ajouter des cartes maison"
  on cartilou.cartes_maison for insert to authenticated
  with check ((select cartilou.est_administrateur()));

create policy "Administrateurs : modifier des cartes maison"
  on cartilou.cartes_maison for update to authenticated
  using ((select cartilou.est_administrateur()))
  with check ((select cartilou.est_administrateur()));

create policy "Administrateurs : retirer des cartes maison"
  on cartilou.cartes_maison for delete to authenticated
  using ((select cartilou.est_administrateur()));


-- ---------------------------------------------------------------------
-- 7. Les images : un espace de stockage PRIVÉ, « catalogue-maison »
--    (décision du 29/11/2026). Ses fichiers ne sont lisibles que par les
--    comptes connectés ; seuls les administrateurs en déposent. Les images
--    se déposent dans le tableau de bord (Storage), sous les noms indiqués
--    par les fichiers du catalogue : « cl-calendrier2024/3.webp »…
-- ---------------------------------------------------------------------
insert into storage.buckets (id, name, public)
values ('catalogue-maison', 'catalogue-maison', false);

create policy "Catalogue maison : voir les images"
  on storage.objects for select to authenticated
  using (bucket_id = 'catalogue-maison');

create policy "Catalogue maison : déposer des images"
  on storage.objects for insert to authenticated
  with check (bucket_id = 'catalogue-maison' and (select cartilou.est_administrateur()));

create policy "Catalogue maison : remplacer des images"
  on storage.objects for update to authenticated
  using (bucket_id = 'catalogue-maison' and (select cartilou.est_administrateur()))
  with check (bucket_id = 'catalogue-maison' and (select cartilou.est_administrateur()));

create policy "Catalogue maison : retirer des images"
  on storage.objects for delete to authenticated
  using (bucket_id = 'catalogue-maison' and (select cartilou.est_administrateur()));
