# EduPlateforme CI — Architecture de la base de données

⚠️ **Ce fichier est obsolète.** Le projet utilisait initialement Firebase (Firestore + Realtime
Database) ; il utilise maintenant **Supabase (Postgres)**.

Le schéma à jour est dans **[`sql/schema.sql`](./sql/schema.sql)** — c'est un fichier `.sql` que
tu colles directement dans le SQL Editor de ton projet Supabase (voir `README.md`, section 1).

Correspondance rapide avec l'ancienne architecture Firestore, si tu veux t'y retrouver :

| Firestore (ancien)              | Supabase / Postgres (actuel)         |
|----------------------------------|----------------------------------------|
| `users/{uid}`                    | table `profiles`                      |
| `servers/{serverId}`             | table `servers`                       |
| `groupes/{groupeId}`             | table `groupes`                       |
| `groupes/{id}/messages/{id}`     | table `messages`                      |
| `matieres/{id}/exercices/{id}`   | tables `matieres` + `exercices`       |
| `compositions/{id}`              | table `compositions`                  |
| `/compositionLive/...` (RTDB)    | table `composition_participants`      |
| `/matchmaking/...` (RTDB)        | table `matchmaking_queue`             |
| Génération de l'ID unique (code) | fonction SQL `generate_edu_id()`      |
| Règles de sécurité Firestore     | Row Level Security (RLS) dans `schema.sql` |
