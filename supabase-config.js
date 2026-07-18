// ============================================================
// EduPlateforme CI — supabase-config.js
// Remplace firebase-config.js : Auth Google + ID unique + groupes + chat/compositions en temps réel.
// A importer avec <script type="module" src="supabase-config.js"></script>
// ============================================================

import { createClient } from "https://esm.sh/@supabase/supabase-js@2";

// --- 1. Configuration ---------------------------------------------------
// Remplace ces deux valeurs par celles de ton projet Supabase :
// Dashboard Supabase > Project Settings > API > "Project URL" et "anon public" key.
// Ce sont des clés PUBLIQUES (comme la config Firebase), tu peux les laisser dans ce fichier.
const SUPABASE_URL = "https://zujuhsqmzqdfijyngtmw.supabase.co";
const SUPABASE_ANON_KEY = "sb_publishable_0PNrhwwXCdmly8_krc7cfw_TJuPAy7p";

export const configuree = !SUPABASE_URL.includes("TON-PROJET") && !SUPABASE_ANON_KEY.includes("TA_CLE");

if (!configuree) {
  console.warn(
    "[EduPlateforme] supabase-config.js utilise encore les valeurs par défaut. " +
    "Remplace SUPABASE_URL et SUPABASE_ANON_KEY par celles de ton projet Supabase " +
    "(Project Settings > API) — sinon la connexion, les groupes et les compositions ne fonctionneront pas."
  );
}

// createClient ne doit JAMAIS faire planter le chargement de la page, même avec des
// identifiants invalides ou non configurés : sinon TOUTES les fonctions plus bas dans
// chaque page (onclick="...") deviendraient indéfinies et tous les boutons du site casseraient.
let _supabase;
try {
  _supabase = createClient(SUPABASE_URL, SUPABASE_ANON_KEY);
} catch (err) {
  console.error("[EduPlateforme] Échec de création du client Supabase :", err);
  // Client factice qui échoue proprement (rejette) au lieu de planter au chargement.
  const echecDoux = async () => ({ data: null, error: new Error("Supabase non configuré") });
  _supabase = {
    auth: {
      getSession: async () => ({ data: { session: null } }),
      onAuthStateChange: () => ({ data: { subscription: { unsubscribe(){} } } }),
      signInWithOAuth: echecDoux, signOut: async () => {},
    },
    from: () => ({ select: echecDoux, insert: echecDoux, update: echecDoux, upsert: echecDoux, eq(){ return this; }, single: echecDoux }),
    channel: () => ({ on(){ return this; }, subscribe(){ return this; }, unsubscribe(){} }),
    removeChannel: () => {},
  };
}
export const supabase = _supabase;

// --- 2. Connexion Google --------------------------------------------------
// Supabase redirige vers Google puis revient sur /auth-callback.html qui décide
// d'envoyer l'élève vers /onboarding.html (premher profil) ou /dashboard.html.
export async function connexionGoogle() {
  const { error } = await supabase.auth.signInWithOAuth({
    provider: "google",
    options: { redirectTo: `${window.location.origin}/auth-callback.html` }
  });
  if (error) {
    console.error("Erreur de connexion :", error);
    alert("La connexion a échoué. Réessaie.");
  }
}

export async function deconnexion() {
  await supabase.auth.signOut();
  window.location.href = "/index.html";
}

// --- 3. Profil élève --------------------------------------------------------
// Récupère (ou crée si première connexion) la ligne "profiles" liée à l'utilisateur.
// Renvoie { profil, estNouveau }.
export async function chargerOuCreerProfil(user) {
  const { data: profil, error } = await supabase
    .from("profiles").select("*").eq("id", user.id).maybeSingle();
  if (error) throw error;
  if (profil) {
    await supabase.from("profiles").update({ last_seen: new Date().toISOString() }).eq("id", user.id);
    return { profil, estNouveau: false };
  }

  const { data: eduId, error: erreurEduId } = await supabase.rpc("generate_edu_id");
  if (erreurEduId) throw erreurEduId;

  const { data: nouveauProfil, error: erreurInsert } = await supabase
    .from("profiles")
    .insert({
      id: user.id,
      nom: user.user_metadata?.full_name || user.email,
      email: user.email,
      photo_url: user.user_metadata?.avatar_url || null,
      edu_id: eduId
    })
    .select().single();
  if (erreurInsert) throw erreurInsert;
  return { profil: nouveauProfil, estNouveau: true };
}

export async function chargerProfil(uid) {
  const { data, error } = await supabase.from("profiles").select("*").eq("id", uid).maybeSingle();
  if (error) throw error;
  return data;
}

// --- 4. Finaliser le profil -> calcule le server_id et rejoint le serveur ---
export async function finaliserProfil(uid, { etablissement, classe, serie, ville, region }) {
  const serverId = serie ? `${classe}-${serie}`.toUpperCase() : classe.toUpperCase();

  const { error: erreurMaj } = await supabase
    .from("profiles")
    .update({ etablissement, classe, serie: serie || null, ville, region, server_id: serverId })
    .eq("id", uid);
  if (erreurMaj) throw erreurMaj;

  // Crée le serveur de classe s'il n'existe pas encore, sinon ajoute l'élève aux membres.
  const { data: serveurExistant } = await supabase.from("servers").select("membres_ids").eq("id", serverId).maybeSingle();
  if (!serveurExistant) {
    await supabase.from("servers").insert({ id: serverId, niveau: classe, serie: serie || null, membres_ids: [uid] });
  } else {
    const membres = new Set(serveurExistant.membres_ids || []);
    membres.add(uid);
    await supabase.from("servers").update({ membres_ids: Array.from(membres) }).eq("id", serverId);
  }

  // Présence en temps réel sur le serveur de classe (Supabase Realtime Presence).
  const canal = supabase.channel(`presence-${serverId}`, { config: { presence: { key: uid } } });
  canal.subscribe((statut) => { if (statut === "SUBSCRIBED") canal.track({ uid, en_ligne: true }); });

  return serverId;
}

// --- 5. Groupes d'étude : création + ajout par ID unique --------------------
export async function creerGroupe(nom, classe, createurUid, createurNom, createurEduId) {
  const { data: groupe, error } = await supabase
    .from("groupes")
    .insert({
      nom, classe, createur_id: createurUid,
      membres: [{ uid: createurUid, nom: createurNom, edu_id: createurEduId, actif: true }]
    })
    .select().single();
  if (error) throw error;
  return groupe.id;
}

// Recherche un élève par son ID unique (EDU-2026-XXXX) puis l'ajoute au groupe.
export async function ajouterMembreParEduId(groupeId, eduIdRecherche) {
  const { data: eleve, error: erreurRecherche } = await supabase
    .from("profiles").select("id, nom, edu_id").eq("edu_id", eduIdRecherche).maybeSingle();
  if (erreurRecherche) throw erreurRecherche;
  if (!eleve) throw new Error("Aucun élève trouvé avec cet ID.");

  const { data: groupe, error: erreurGroupe } = await supabase
    .from("groupes").select("membres").eq("id", groupeId).single();
  if (erreurGroupe) throw erreurGroupe;

  const membres = [...(groupe.membres || []), { uid: eleve.id, nom: eleve.nom, edu_id: eleve.edu_id, actif: true }];
  const { error: erreurMaj } = await supabase.from("groupes").update({ membres }).eq("id", groupeId);
  if (erreurMaj) throw erreurMaj;
}

// Charge tous les groupes dont l'élève fait partie (recherche dans le JSON "membres").
export async function chargerMesGroupes(uid) {
  const { data, error } = await supabase.from("groupes").select("*").contains("membres", [{ uid }]);
  if (error) { console.error(error); return []; }
  return data || [];
}

// --- 6. Chat de groupe en temps réel (table "messages" + Realtime) ----------
export async function ecouterMessagesGroupe(groupeId, callback) {
  const { data: messagesInitiaux } = await supabase
    .from("messages").select("*").eq("groupe_id", groupeId).order("created_at", { ascending: true });
  callback(messagesInitiaux || []);

  const canal = supabase
    .channel(`messages-${groupeId}`)
    .on("postgres_changes",
      { event: "INSERT", schema: "public", table: "messages", filter: `groupe_id=eq.${groupeId}` },
      async () => {
        const { data } = await supabase
          .from("messages").select("*").eq("groupe_id", groupeId).order("created_at", { ascending: true });
        callback(data || []);
      })
    .subscribe();

  return () => supabase.removeChannel(canal); // à appeler pour arrêter l'écoute
}

export async function envoyerMessageGroupe(groupeId, auteurId, auteurNom, texte, imageURL = null) {
  const { error } = await supabase
    .from("messages")
    .insert({ groupe_id: groupeId, auteur_id: auteurId, auteur_nom: auteurNom, texte, image_url: imageURL });
  if (error) throw error;
}

// --- 7. Composition en temps réel (table "composition_participants") -------
export function ecouterProgressionComposition(compoId, callback) {
  supabase.from("composition_participants").select("*").eq("composition_id", compoId)
    .then(({ data }) => callback(versObjetParUid(data)));

  const canal = supabase
    .channel(`composition-${compoId}`)
    .on("postgres_changes",
      { event: "*", schema: "public", table: "composition_participants", filter: `composition_id=eq.${compoId}` },
      async () => {
        const { data } = await supabase.from("composition_participants").select("*").eq("composition_id", compoId);
        callback(versObjetParUid(data));
      })
    .subscribe();

  return () => supabase.removeChannel(canal);
}

function versObjetParUid(lignes) {
  const obj = {};
  for (const l of lignes || []) obj[l.uid] = { progression: l.progression, scoreLive: l.score_live };
  return obj;
}

export async function mettreAJourProgression(compoId, uid, progression, scoreLive) {
  await supabase.from("composition_participants").upsert({
    composition_id: compoId, uid, progression, score_live: scoreLive, derniere_activite: new Date().toISOString()
  });
}

// File d'attente publique pour le matchmaking ("Ligne ouverte")
export async function rejoindreMatchmaking(serverId, matiereId, uid) {
  await supabase.from("matchmaking_queue").upsert({ server_id: serverId, matiere_id: matiereId, uid, joined_at: new Date().toISOString() });
}

export function ecouterFileMatchmaking(serverId, matiereId, callback) {
  supabase.from("matchmaking_queue").select("*").eq("server_id", serverId).eq("matiere_id", matiereId)
    .then(({ data }) => callback(versObjetParUidSimple(data)));

  const canal = supabase
    .channel(`matchmaking-${serverId}-${matiereId}`)
    .on("postgres_changes",
      { event: "*", schema: "public", table: "matchmaking_queue", filter: `server_id=eq.${serverId}` },
      async () => {
        const { data } = await supabase.from("matchmaking_queue").select("*").eq("server_id", serverId).eq("matiere_id", matiereId);
        callback(versObjetParUidSimple(data));
      })
    .subscribe();

  return () => supabase.removeChannel(canal);
}

function versObjetParUidSimple(lignes) {
  const obj = {};
  for (const l of lignes || []) obj[l.uid] = l.joined_at;
  return obj;
}

// --- 8. Observer l'état de connexion globalement ---------------------------
export function observerConnexion(callback) {
  supabase.auth.getSession().then(({ data: { session } }) => callback(session?.user ?? null));
  supabase.auth.onAuthStateChange((_event, session) => callback(session?.user ?? null));
}
