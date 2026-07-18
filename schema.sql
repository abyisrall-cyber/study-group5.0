-- ============================================================
-- EduPlateforme CI — schéma Supabase (remplace Firestore + Realtime DB)
-- À coller en une fois dans : Dashboard Supabase > SQL Editor > New query > Run
-- ============================================================

create extension if not exists pgcrypto;

-- --- Profils élèves (remplace users/{uid}) ---------------------------------
create table profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  nom text,
  email text,
  photo_url text,
  edu_id text unique not null,
  etablissement text,
  classe text,
  serie text,
  ville text,
  region text,
  server_id text,
  stats jsonb default '{"compositionsFaites":0,"scoreMoyen":0,"matieresFortes":[]}',
  created_at timestamptz default now(),
  last_seen timestamptz default now()
);

-- Génère un ID du type EDU-2026-0001, atomique via une séquence par année.
create sequence if not exists edu_id_seq;
create or replace function generate_edu_id()
returns text language plpgsql as $$
declare
  annee text := to_char(now(), 'YYYY');
  n bigint := nextval('edu_id_seq');
begin
  return 'EDU-' || annee || '-' || lpad(n::text, 4, '0');
end;
$$;

-- --- Serveurs de classe (remplace servers/{serverId}) ----------------------
create table servers (
  id text primary key,          -- ex: "TERMINALE-D", "3EME"
  niveau text,
  serie text,
  membres_ids uuid[] default '{}'
);

-- --- Groupes d'étude (remplace groupes/{groupeId}) -------------------------
create table groupes (
  id uuid primary key default gen_random_uuid(),
  nom text not null,
  classe text,
  createur_id uuid references profiles(id),
  membres jsonb default '[]',   -- [{uid, nom, edu_id, actif}]
  composition_en_cours uuid,
  created_at timestamptz default now()
);

-- --- Messages de chat (remplace groupes/{id}/messages) ---------------------
create table messages (
  id bigint generated always as identity primary key,
  groupe_id uuid references groupes(id) on delete cascade,
  auteur_id uuid references profiles(id),
  auteur_nom text,
  texte text,
  image_url text,
  created_at timestamptz default now()
);

-- --- Matières et sujets (remplace matieres/{id}/exercices/{id}) ------------
create table matieres (
  id text primary key,          -- ex: "mathematiques-3eme"
  nom text,
  classe text
);

create table exercices (
  id text primary key,
  matiere_id text references matieres(id) on delete cascade,
  type text default 'examen_national',
  titre text,
  session int,
  zone text,
  serie text,
  coefficient int,
  duree text,
  difficulte text,
  parties jsonb,                -- [{nom, bareme, enonce, corrige}]
  corrige jsonb
);

-- --- Compositions chronométrées (remplace compositions/{id}) ---------------
create table compositions (
  id uuid primary key default gen_random_uuid(),
  matiere_id text references matieres(id),
  groupe_id uuid references groupes(id),
  questions jsonb,
  created_at timestamptz default now()
);

-- Progression live pendant une composition (remplace compositionLive/{id} en RTDB)
create table composition_participants (
  composition_id uuid,
  uid uuid references profiles(id),
  progression int default 0,
  score_live numeric default 0,
  derniere_activite timestamptz default now(),
  primary key (composition_id, uid)
);

-- File d'attente publique "Ligne ouverte" (remplace matchmaking/{...} en RTDB)
create table matchmaking_queue (
  server_id text,
  matiere_id text,
  uid uuid references profiles(id),
  joined_at timestamptz default now(),
  primary key (server_id, matiere_id, uid)
);

-- ============================================================
-- Row Level Security — activée partout, règles simples pour démarrer vite.
-- Tout utilisateur connecté peut lire/écrire ; à durcir plus tard si besoin
-- (ex: limiter l'écriture des messages à leurs propres groupes).
-- ============================================================
alter table profiles enable row level security;
alter table servers enable row level security;
alter table groupes enable row level security;
alter table messages enable row level security;
alter table matieres enable row level security;
alter table exercices enable row level security;
alter table compositions enable row level security;
alter table composition_participants enable row level security;
alter table matchmaking_queue enable row level security;

create policy "lecture publique profiles" on profiles for select using (true);
create policy "ecriture propre profil" on profiles for insert with check (auth.uid() = id);
create policy "maj propre profil" on profiles for update using (auth.uid() = id);

create policy "lecture publique servers" on servers for select using (true);
create policy "ecriture servers" on servers for insert with check (auth.role() = 'authenticated');
create policy "maj servers" on servers for update using (auth.role() = 'authenticated');

create policy "lecture publique groupes" on groupes for select using (true);
create policy "ecriture groupes" on groupes for insert with check (auth.role() = 'authenticated');
create policy "maj groupes" on groupes for update using (auth.role() = 'authenticated');

create policy "lecture publique messages" on messages for select using (true);
create policy "ecriture messages" on messages for insert with check (auth.role() = 'authenticated');

create policy "lecture publique matieres" on matieres for select using (true);
create policy "lecture publique exercices" on exercices for select using (true);

create policy "lecture publique compositions" on compositions for select using (true);
create policy "ecriture compositions" on compositions for insert with check (auth.role() = 'authenticated');

create policy "lecture publique composition_participants" on composition_participants for select using (true);
create policy "ecriture composition_participants" on composition_participants for all using (auth.role() = 'authenticated');

create policy "lecture publique matchmaking_queue" on matchmaking_queue for select using (true);
create policy "ecriture matchmaking_queue" on matchmaking_queue for all using (auth.role() = 'authenticated');

-- Active le Realtime (nécessaire pour que ecouterMessagesGroupe / compositions / matchmaking fonctionnent)
alter publication supabase_realtime add table messages;
alter publication supabase_realtime add table composition_participants;
alter publication supabase_realtime add table matchmaking_queue;
