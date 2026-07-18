# EduPlateforme CI — Guide de démarrage (Supabase + Vercel)

Plateforme éducative ivoirienne (CP1 → Terminale). Stack : HTML/JS vanilla + Tailwind CDN + **Supabase**
(Auth Google, base Postgres, temps réel). Zéro build, zéro serveur à gérer — tout se déploie tel quel sur Vercel.

## Ce que tu as
- `index.html` → landing page (connexion Google)
- `onboarding.html` → formulaire profil élève (établissement / classe / série / ville / région)
- `dashboard.html` → tableau de bord élève (ID unique, matières, stats)
- `matieres.html` → liste des matières + sujets BEPC/BAC (lus depuis `data/exercices.json`)
- `groupes.html` → groupes d'étude + chat en temps réel
- `compositions.html` → composition chronométrée, matchmaking public, progression en direct
- `auth-callback.html` → page technique de retour après connexion Google
- `supabase-config.js` → toute la logique : auth, ID unique, groupes, chat/compositions temps réel
- `sql/schema.sql` → schéma complet de la base Postgres (à coller une fois dans Supabase)
- `data/exercices.json` → 26 sujets BEPC/BAC déjà structurés (voir plus bas)
- `vercel.json` → config de déploiement statique

## 1. Créer le projet Supabase (5 min, gratuit)
1. Va sur https://supabase.com → **New project**.
2. Une fois le projet créé, ouvre **SQL Editor > New query**, colle le contenu entier de
   `sql/schema.sql`, clique **Run**. Ça crée toutes les tables, la génération d'ID unique
   (`EDU-2026-XXXX`), les règles de sécurité (RLS) et active le temps réel.
3. Va dans **Authentication > Providers > Google**, active-le. Il te faut un Client ID/Secret
   Google OAuth (Google Cloud Console → Identifiants → ID client OAuth → type "Application Web" →
   ajoute comme URI de redirection celle que Supabase t'affiche sur cette même page).
4. Va dans **Project Settings > API** : copie le **Project URL** et la clé **anon public**.
5. Ouvre `supabase-config.js` et remplace `SUPABASE_URL` et `SUPABASE_ANON_KEY` par ces valeurs
   (ce sont des clés publiques, sans risque à laisser dans le code — la sécurité vient des règles
   RLS définies dans `schema.sql`).

## 2. Importer les sujets BEPC/BAC dans Supabase
`data/exercices.json` est déjà lu directement par `matieres.html` en statique — les 26 sujets
s'affichent **sans rien faire de plus**. Si tu préfères aussi les avoir dans la base (pour les
gérer, en ajouter, ou changer de source plus tard sans redéployer le site) :
1. Ouvre **SQL Editor > New query** dans Supabase.
2. Colle le contenu entier de `sql/import-exercices.sql`, clique **Run**.
3. Ça insère les 16 matières et les 26 sujets dans les tables `matieres`/`exercices`. Le script
   est ré-exécutable sans risque (il met à jour au lieu de dupliquer si tu le relances).

## 3. Déploiement Vercel
```
vercel --prod
```
Choisis "Other" comme framework preset (pas de build). Le dossier racine est déjà prêt tel quel.

## Contenu déjà importé (`data/exercices.json`)
- **BEPC 2026 Zone I** : Mathématiques, Physique-Chimie (+corrigé), Histoire-Géo (+corrigé),
  Composition française, Allemand, Espagnol, Anglais zones I (+corrigé)/II/III
- **BEPC 2025 Anglais** zones I (+corrigé)/II/III (référence)
- **BAC Blanc 2022 (Korhogo, Série C)** : Physique-Chimie, Mathématiques, SVT, Histoire-Géo,
  Français, Philosophie
- **BAC Blanc 2022 (Boundiali, Série A1-A2)** : Philosophie, Anglais, Allemand LV1, Allemand LV2,
  Mathématiques, Français, Histoire-Géo, Espagnol

## Reste à faire
- Brancher les vraies questions de `compositions.html` (actuellement 3 questions de démo) sur
  `data/exercices.json` ou la table `exercices`.
- Les leçons/vidéos de `matieres.html` sont encore des données de démo.

## ⚠️ Sécurité
Ne mets jamais ta clé Supabase **service_role** (celle qui contourne les règles RLS) dans le
code du site — seule la clé **anon public** va dans `supabase-config.js`. Si tu ajoutes plus
tard une fonction serveur (génération de PDF, appel à une IA...), toute clé secrète va
**uniquement** en variable d'environnement Vercel, jamais dans un fichier commité.
