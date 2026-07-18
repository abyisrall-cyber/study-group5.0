-- ============================================================
-- Import des sujets BEPC/BAC dans Supabase
-- À coller dans : Dashboard Supabase > SQL Editor > New query > Run
-- Ré-exécutable sans risque (ON CONFLICT DO UPDATE).
-- ============================================================

-- 1. Matières
insert into matieres (id, nom, classe) values ('allemand-3eme', 'Allemand', '3EME') on conflict (id) do update set nom = excluded.nom, classe = excluded.classe;
insert into matieres (id, nom, classe) values ('allemand-terminale', 'Allemand', 'TERMINALE') on conflict (id) do update set nom = excluded.nom, classe = excluded.classe;
insert into matieres (id, nom, classe) values ('anglais-3eme', 'Anglais', '3EME') on conflict (id) do update set nom = excluded.nom, classe = excluded.classe;
insert into matieres (id, nom, classe) values ('anglais-terminale', 'Anglais', 'TERMINALE') on conflict (id) do update set nom = excluded.nom, classe = excluded.classe;
insert into matieres (id, nom, classe) values ('espagnol-3eme', 'Espagnol', '3EME') on conflict (id) do update set nom = excluded.nom, classe = excluded.classe;
insert into matieres (id, nom, classe) values ('espagnol-terminale', 'Espagnol', 'TERMINALE') on conflict (id) do update set nom = excluded.nom, classe = excluded.classe;
insert into matieres (id, nom, classe) values ('francais-3eme', 'Français', '3EME') on conflict (id) do update set nom = excluded.nom, classe = excluded.classe;
insert into matieres (id, nom, classe) values ('francais-terminale', 'Français', 'TERMINALE') on conflict (id) do update set nom = excluded.nom, classe = excluded.classe;
insert into matieres (id, nom, classe) values ('histoire-geographie-3eme', 'Histoire-Géographie', '3EME') on conflict (id) do update set nom = excluded.nom, classe = excluded.classe;
insert into matieres (id, nom, classe) values ('histoire-geographie-terminale', 'Histoire-Géographie', 'TERMINALE') on conflict (id) do update set nom = excluded.nom, classe = excluded.classe;
insert into matieres (id, nom, classe) values ('mathematiques-3eme', 'Mathématiques', '3EME') on conflict (id) do update set nom = excluded.nom, classe = excluded.classe;
insert into matieres (id, nom, classe) values ('mathematiques-terminale', 'Mathématiques', 'TERMINALE') on conflict (id) do update set nom = excluded.nom, classe = excluded.classe;
insert into matieres (id, nom, classe) values ('philosophie-terminale', 'Philosophie', 'TERMINALE') on conflict (id) do update set nom = excluded.nom, classe = excluded.classe;
insert into matieres (id, nom, classe) values ('physique-chimie-3eme', 'Physique-Chimie', '3EME') on conflict (id) do update set nom = excluded.nom, classe = excluded.classe;
insert into matieres (id, nom, classe) values ('physique-chimie-terminale', 'Physique-Chimie', 'TERMINALE') on conflict (id) do update set nom = excluded.nom, classe = excluded.classe;
insert into matieres (id, nom, classe) values ('svt-terminale', 'SVT', 'TERMINALE') on conflict (id) do update set nom = excluded.nom, classe = excluded.classe;

-- 2. Sujets (exercices)
insert into exercices (id, matiere_id, type, titre, session, zone, serie, coefficient, duree, difficulte, parties, corrige) values (
  'bepc-2026-maths-zone1',
  'mathematiques-3eme',
  'examen_national',
  'BEPC 2026 - Mathématiques - Zone I',
  2026,
  'I',
  NULL,
  3,
  '2h',
  'difficile',
  '[{"nom": "Exercice 1", "bareme": 2, "enonce": "QCM : pour 4 énoncés (inverse de √5-2 ; solution du système {-2x+3y=8, x+2y=3} ; classe modale d''une série statistique ; forme factorisée de x²-12x+36), choisir parmi 4 propositions laquelle est vraie."}, {"nom": "Exercice 2", "bareme": 3, "enonce": "Vrai/Faux : colinéarité de vecteurs EK et EF (EK=-3/2 EF) ; parallélisme de deux droites (D1): y=-3x+4 et (D2): y=-1/3x+2 ; angle inscrit/angle au centre sur un cercle (GMH=40°, GOH=20°) ; volume d''un cône (rayon 6cm, hauteur 10cm)."}, {"nom": "Exercice 3", "bareme": 3, "enonce": "Application affine f telle que f(2)=1 et f(-1)=7. 1) Justifier que f est décroissante. 2) a) Justifier que f(x)=-2x+5. b) Calculer l''image de 1/2 par f."}, {"nom": "Exercice 4", "bareme": 4, "enonce": "Plan muni d''un repère (O,I,J). Points E(-1;0), F(3;6), H(7;-1), K(1;3). 1) Justifier que EF a pour coordonnées (4;6). 2) Justifier que K est le milieu de [EF]. 3) Sachant que KH a pour coordonnées (6;-4), justifier que EF et KH sont orthogonaux."}, {"nom": "Exercice 5", "bareme": 4, "enonce": "On donne 2√3-4 et √(28-16√3). 1) a) Comparer 2√3 et 4. b) Justifier que 2√3-4<0. 2) a) Justifier que (2√3-4)²=28-16√3. b) Justifier que √(28-16√3)=4-2√3. 3) Déterminer l''encadrement de 2√3-4 par deux décimaux consécutifs d''ordre 2 (1,732<√3<1,733)."}, {"nom": "Exercice 6", "bareme": 4, "enonce": "Problème concret (carrelage d''une terrasse) : un père veut carreler une terrasse triangulaire (AC=10m, AB=8m, BC=6m) avec deux types de carreaux A (0,25m², 900F) et B (0,30m², 1000F), zones délimitées par [MN] et [BE] parallèles (AM=2m côté 8m, hauteur 6m, hypoténuse 2,5m au sommet). Budget 80 000F. 1) Justifier que AC=10m. 2) Justifier que MN=4,5m. 3) Déterminer si le budget est suffisant."}]'::jsonb,
  NULL
)
on conflict (id) do update set
  matiere_id = excluded.matiere_id, type = excluded.type, titre = excluded.titre,
  session = excluded.session, zone = excluded.zone, serie = excluded.serie,
  coefficient = excluded.coefficient, duree = excluded.duree, difficulte = excluded.difficulte,
  parties = excluded.parties, corrige = excluded.corrige;
insert into exercices (id, matiere_id, type, titre, session, zone, serie, coefficient, duree, difficulte, parties, corrige) values (
  'bepc-2026-pc-zone1',
  'physique-chimie-3eme',
  'examen_national',
  'BEPC 2026 - Physique-Chimie - Zone I',
  2026,
  'I',
  NULL,
  2,
  '2h',
  'moyen',
  '[{"nom": "Exercice 1 - Physique (5 pts)", "bareme": 5, "enonce": "A) Relier chaque grandeur physique (énergie électrique, intensité, puissance électrique) à son unité (ampère, watt, ohm, joule). B) Vrai/Faux sur les conducteurs ohmiques en série et leur caractéristique. C) Texte à trous sur la myopie/hypermétropie (lentille convergente/divergente).", "corrige": "A) Énergie électrique→joule ; Intensité→ampère ; Puissance électrique→watt. B) 1-Faux, 2-Vrai, 3-Vrai. C) ...on dit qu''il est MYOPE et on le corrige avec une LENTILLE DIVERGENTE. Par contre, un œil qui ne voit pas correctement de près est HYPERMÉTROPE et on le corrige avec une LENTILLE CONVERGENTE."}, {"nom": "Exercice 1 - Chimie (3 pts)", "bareme": 3, "enonce": "A) Écrire l''équation-bilan de l''électrolyse de l''eau et de la réduction de l''oxyde ferrique par l''aluminium ; définir un oxydant. B) Compléter des phrases sur le bleu de bromothymol, le pH d''une solution diluée, l''ion basique.", "corrige": "1.1 2H2O → 2H2 + O2 ; 1.2 Fe2O3 + 2Al → 2Fe + Al2O3. Un oxydant est un corps qui capte un ou plusieurs électrons (accepté : qui cède/qui perd de l''oxygène selon variante). B) 1. le BBT devient vert en solution neutre. 2. le pH augmente quand on dilue une solution acide. 3. l''ion hydroxyde (OH-) est responsable de la basicité."}, {"nom": "Exercice 2 (7 pts)", "bareme": 7, "enonce": "TP : établir la relation entre poussée d''Archimède PA et poids du liquide déplacé PL. Données : poids du solide dans l''air = 4,5N, poids apparent dans l''eau = 2,5N, V1=310cm³, V2=510cm³, g=10N/kg, ρeau=1kg/dm³. 1) Définir la poussée d''Archimède. 2) Donner le poids du solide. 3) Déterminer PA, le volume déplacé VL, et PL. 4) Écrire la relation entre PA et PL.", "corrige": "1) La poussée d''Archimède est la force exercée par un liquide (fluide) sur un corps immergé. 2) P=4,5N. 3.1) PA=P-P''=4,5-2,5=2N. 3.2) VL=V2-V1=510-310=200cm³. 3.3) PL=ρeau×VL×g=1×0,2×10=2N. 4) PA=PL."}, {"nom": "Exercice 3 (5 pts)", "bareme": 5, "enonce": "Combustion du butane : deux produits formés, l''un trouble l''eau de chaux, l''autre bleuit le sulfate de cuivre anhydre. 1) Formule brute et formules semi-développées du butane. 2) Nommer les deux produits. 3) Équation-bilan de la combustion. 4) Deux effets néfastes sur l''environnement.", "corrige": "1.1) C4H10. 1.2) CH3-CH2-CH2-CH3 et CH3-CH(CH3)-CH3. 2.1) le dioxyde de carbone (trouble l''eau de chaux). 2.2) l''eau (bleuit le sulfate de cuivre anhydre). 3) 2C4H10 + 13O2 → 8CO2 + 10H2O. 4) Réchauffement climatique ; inondations (toute réponse correcte acceptée)."}]'::jsonb,
  NULL
)
on conflict (id) do update set
  matiere_id = excluded.matiere_id, type = excluded.type, titre = excluded.titre,
  session = excluded.session, zone = excluded.zone, serie = excluded.serie,
  coefficient = excluded.coefficient, duree = excluded.duree, difficulte = excluded.difficulte,
  parties = excluded.parties, corrige = excluded.corrige;
insert into exercices (id, matiere_id, type, titre, session, zone, serie, coefficient, duree, difficulte, parties, corrige) values (
  'bepc-2026-hg-zone1',
  'histoire-geographie-3eme',
  'examen_national',
  'BEPC 2026 - Histoire-Géographie - Zone I',
  2026,
  'I',
  NULL,
  2,
  '2h',
  'moyen',
  '[{"nom": "Exercice I (4 pts)", "bareme": 4, "enonce": "A) Vrai/Faux sur 4 affirmations (indépendance CI le 07/08/1960 ; crises socio-politiques cause du retard économique africain ; Rwanda en Afrique australe ; Auschwitz camp nazi 2GM). B) Classer des activités économiques ivoiriennes (montage automobile, transport, reboisement, raffinage du pétrole, commerce extérieur, élevage, télécommunications, tourisme balnéaire) par secteur primaire/secondaire/tertiaire.", "corrige": "A) 1-Vrai, 2-Vrai, 3-Faux (Afrique de l''Est), 4-Vrai. B) Primaire : reboisement, élevage. Secondaire : montage automobile, raffinage du pétrole. Tertiaire : transport, commerce extérieur, télécommunications, tourisme balnéaire."}, {"nom": "Exercice II (10 pts)", "bareme": 10, "enonce": "Conférence sur le développement économique de la CI : le conférencier affirme une économie solide grâce à la politique de l''État et à la générosité du milieu naturel. 1) De quoi s''agit-il ? 2) Expliquer le rôle du milieu naturel. 3) Es-tu d''accord avec l''affirmation d''une économie solide ? Justifier.", "corrige": "1) Les facteurs/fondements/atouts politiques et naturels du développement économique de la Côte d''Ivoire. 2) Le milieu naturel participe au dynamisme via : un relief plat favorable aux infrastructures, un climat humide propice à l''agriculture, un réseau hydrographique dense (barrages, pêche), une façade maritime (échanges commerciaux), un sous-sol riche en minerais et ressources énergétiques. 3) Oui : agriculture performante (1er rang mondial cacao, 3e rang hévéa, 1er rang anacarde), secteur industriel en plein essor, balance commerciale excédentaire, économie motrice de l''UEMOA, croissance soutenue (+6%/an)."}, {"nom": "Exercice III (6 pts)", "bareme": 6, "enonce": "Construire la frise chronologique des étapes de la création de l''Union Africaine à partir des dates (1999, 2000, 2001, 2002) et événements (déclaration de Syrte, adoption du traité constitutif, signature de l''acte constitutif, lancement officiel à Durban). Donner un titre à la frise.", "corrige": "1999 : Déclaration de Syrte. 2000 : Adoption du traité constitutif. 2001 : Signature de l''acte constitutif de l''UA. 2002 : Lancement officiel de l''UA à Durban. Titre : « Les étapes de la création de l''Union Africaine »."}]'::jsonb,
  NULL
)
on conflict (id) do update set
  matiere_id = excluded.matiere_id, type = excluded.type, titre = excluded.titre,
  session = excluded.session, zone = excluded.zone, serie = excluded.serie,
  coefficient = excluded.coefficient, duree = excluded.duree, difficulte = excluded.difficulte,
  parties = excluded.parties, corrige = excluded.corrige;
insert into exercices (id, matiere_id, type, titre, session, zone, serie, coefficient, duree, difficulte, parties, corrige) values (
  'bepc-2026-francaise-zone1',
  'francais-3eme',
  'examen_national',
  'BEPC 2026 - Composition française - Zone I',
  2026,
  'I',
  NULL,
  2,
  '2h',
  'difficile',
  '[{"nom": "Premier sujet (au choix) - Texte argumentatif", "bareme": 20, "enonce": "Lors d''une conférence sur l''école, le conférencier affirme : « L''école ne parvient pas à être un facteur de cohésion sociale. » 1) Identifie le thème abordé (2 pts). 2) Reformule la thèse du conférencier (4 pts). 3) Rédige un texte argumentatif pour réfuter cette thèse (14 pts)."}, {"nom": "Deuxième sujet (au choix) - Résumé de texte argumentatif", "bareme": 20, "enonce": "Texte de Karolina Grabowska, « Les réseaux sociaux : un tremplin pour les adolescents » (282 mots). I) Questions (6 pts) : A- Compréhension : relever deux avantages des réseaux sociaux pour les adolescents (4pts) ; quelle est la thèse réfutée par l''auteur (2pts). B- Vocabulaire : expliquer en contexte le mot « tremplins » (2pts). II) Résumé (14 pts) : résumer le texte au tiers de son volume initial (marge de ±10% tolérée)."}]'::jsonb,
  NULL
)
on conflict (id) do update set
  matiere_id = excluded.matiere_id, type = excluded.type, titre = excluded.titre,
  session = excluded.session, zone = excluded.zone, serie = excluded.serie,
  coefficient = excluded.coefficient, duree = excluded.duree, difficulte = excluded.difficulte,
  parties = excluded.parties, corrige = excluded.corrige;
insert into exercices (id, matiere_id, type, titre, session, zone, serie, coefficient, duree, difficulte, parties, corrige) values (
  'bepc-2026-allemand-zone1',
  'allemand-3eme',
  'examen_national',
  'BEPC 2026 - Langue vivante 2 : Allemand - Zone I',
  2026,
  'I',
  NULL,
  1,
  '2h',
  'moyen',
  '[{"nom": "Texte", "bareme": 0, "enonce": "Texte « Wir feiern ein Fest in der Schule » : récit d''une élève sur le Lichterfest (fête des lumières) célébré à l''école."}, {"nom": "I. Textverständnis (6 pts)", "bareme": 6, "enonce": "1) Richtig/Falsch (3 affirmations). 2) Recopier des phrases selon le texte. 3) Répondre aux questions : nom de la fête, ce que les enfants ont mangé, avis personnel sur les fêtes traditionnelles."}, {"nom": "II. Sprachkompetenz (10 pts)", "bareme": 10, "enonce": "A) Vocabulaire : contraires de mots soulignés ; 3 mots liés à « Fest ». B) Sprechbereich : réponses à des situations (anniversaire, nouvel an). C) Grammaire : mettre des phrases au futur I ; relier des propositions (ob/wenn/dass). D) Traduction français ↔ allemand."}, {"nom": "III. Freie Produktion (4 pts)", "bareme": 4, "enonce": "Décrire à un correspondant allemand curieux : 1) Nommer deux fêtes ivoiriennes. 2) Raconter une fête vécue."}]'::jsonb,
  NULL
)
on conflict (id) do update set
  matiere_id = excluded.matiere_id, type = excluded.type, titre = excluded.titre,
  session = excluded.session, zone = excluded.zone, serie = excluded.serie,
  coefficient = excluded.coefficient, duree = excluded.duree, difficulte = excluded.difficulte,
  parties = excluded.parties, corrige = excluded.corrige;
insert into exercices (id, matiere_id, type, titre, session, zone, serie, coefficient, duree, difficulte, parties, corrige) values (
  'bepc-2026-espagnol-zone1',
  'espagnol-3eme',
  'examen_national',
  'BEPC 2026 - Langue vivante 2 : Espagnol - Zone I',
  2026,
  'I',
  NULL,
  1,
  '2h',
  'moyen',
  '[{"nom": "Texte", "bareme": 0, "enonce": "Texte « La juventud e internet » : la relation entre jeunesse et internet, opportunités (accès à l''information, apprentissage) et risques (ciberacoso, addiction aux réseaux sociaux)."}, {"nom": "A. Comprensión (10 pts)", "bareme": 10, "enonce": "I) QCM à 4 questions sur le texte. II) Vrai/Faux sur 6 idées. III) Remettre 6 phrases dans l''ordre chronologique."}, {"nom": "B. Uso de la lengua (5 pts)", "bareme": 5, "enonce": "I) Relier 5 mots à leurs antonymes (jóvenes/ancianos, ventajas/inconvenientes, global/particular, virtual/real, concluir/introducir). II) Donner l''infinitif dérivé de 5 substantifs (educación, crecimiento, exposición, producción, creación)."}, {"nom": "C. Producción (5 pts)", "bareme": 5, "enonce": "Rédiger un article de 6 lignes pour donner son opinion sur les usages d''internet, après une conférence à l''Ambassade d''Espagne. Enumérer deux expressions pour donner une opinion."}]'::jsonb,
  NULL
)
on conflict (id) do update set
  matiere_id = excluded.matiere_id, type = excluded.type, titre = excluded.titre,
  session = excluded.session, zone = excluded.zone, serie = excluded.serie,
  coefficient = excluded.coefficient, duree = excluded.duree, difficulte = excluded.difficulte,
  parties = excluded.parties, corrige = excluded.corrige;
insert into exercices (id, matiere_id, type, titre, session, zone, serie, coefficient, duree, difficulte, parties, corrige) values (
  'bepc-2026-anglais-zone1',
  'anglais-3eme',
  'examen_national',
  'BEPC 2026 - Langue vivante 1 : Anglais - Zone I (Sport and Education)',
  2026,
  'I',
  NULL,
  1,
  '2h',
  'moyen',
  '[{"nom": "Part One: Reading (8 pts)", "bareme": 8, "enonce": "Texte ''Sport and Education'' : bienfaits du sport à l''école (confiance, discipline, réussite scolaire, cohésion nationale). A) Vocabulary check : relier 9 mots à leur synonyme. B) 4 questions de compréhension.", "corrige": "A) 1-f (confidence), 2-h (idea), 3-j (absence of success), 4-g (point of view), 5-a (good times and bad times), 6-c (probable), 7-e (favours), 8-d (honour), 9-b (established). B) 1) Sport develops discipline and confidence, and reinforces bones and muscles. 2) Yes, students who compete in sports get better grades and graduate at higher rates. 3) Sport helps students avoid drugs, unplanned pregnancies and depression. 4) Sport promotes unity, national pride, cooperation and peaceful citizenship."}, {"nom": "Part Two: Language in Use (6 pts)", "bareme": 6, "enonce": "Task 1 : compléter un texte à trous sur le sport et l''éducation (for/in/between/at). Task 2 : choisir la bonne forme verbale dans un texte sur la santé.", "corrige": "Task 1 : 1-between, 2-in, 3-for, 4-at. Task 2 : 1-helps, 2-playing, 3-will feel, 4-thought."}, {"nom": "Part Three: Writing (6 pts)", "bareme": 6, "enonce": "Compléter une conversation en ligne avec un ami libérien sur les bienfaits du sport (6 réponses à rédiger).", "corrige": "Réponses modèles fournies dans le corrigé officiel (accepter toute réponse cohérente affirmant la pratique du sport à l''école, sa fréquence, le sport préféré et ses bienfaits pour la santé et la concentration)."}]'::jsonb,
  NULL
)
on conflict (id) do update set
  matiere_id = excluded.matiere_id, type = excluded.type, titre = excluded.titre,
  session = excluded.session, zone = excluded.zone, serie = excluded.serie,
  coefficient = excluded.coefficient, duree = excluded.duree, difficulte = excluded.difficulte,
  parties = excluded.parties, corrige = excluded.corrige;
insert into exercices (id, matiere_id, type, titre, session, zone, serie, coefficient, duree, difficulte, parties, corrige) values (
  'bepc-2026-anglais-zone2',
  'anglais-3eme',
  'examen_national',
  'BEPC 2026 - Langue vivante 1 : Anglais - Zone II (The Seed of Education)',
  2026,
  'II',
  NULL,
  1,
  '2h',
  'moyen',
  '[{"nom": "Part One: Reading (8 pts)", "bareme": 8, "enonce": "Texte ''The Seed of Education'' (extrait de Journeys of an African Father) : un père envoie son fils à l''école malgré les traditions, l''éducation comme graine porteuse de fruits pour la famille. A) Vocabulary check (9 mots). B) 4 questions de compréhension."}, {"nom": "Part Two: Language in Use (6 pts)", "bareme": 6, "enonce": "Task 1 : texte à trous sur l''école (with/for/in/at/about). Task 2 : choisir la bonne forme verbale."}, {"nom": "Part Three: Writing (6 pts)", "bareme": 6, "enonce": "Compléter une conversation téléphonique avec un ami ghanéen sur l''importance de l''école (6 réponses)."}]'::jsonb,
  NULL
)
on conflict (id) do update set
  matiere_id = excluded.matiere_id, type = excluded.type, titre = excluded.titre,
  session = excluded.session, zone = excluded.zone, serie = excluded.serie,
  coefficient = excluded.coefficient, duree = excluded.duree, difficulte = excluded.difficulte,
  parties = excluded.parties, corrige = excluded.corrige;
insert into exercices (id, matiere_id, type, titre, session, zone, serie, coefficient, duree, difficulte, parties, corrige) values (
  'bepc-2026-anglais-zone3',
  'anglais-3eme',
  'examen_national',
  'BEPC 2026 - Langue vivante 1 : Anglais - Zone III (Ali''s Story)',
  2026,
  'III',
  NULL,
  1,
  '2h',
  'moyen',
  '[{"nom": "Part One: Reading (8 pts)", "bareme": 8, "enonce": "Texte ''Ali''s Story'' : un accord de triche aux examens qui se retourne contre son instigateur (moralité : l''honnêteté paie). A) Vocabulary check (9 mots). B) 4 questions de compréhension."}, {"nom": "Part Two: Language in Use (6 pts)", "bareme": 6, "enonce": "Task 1 : texte à trous sur la triche à l''école (of/to/in/back/on). Task 2 : choisir la bonne forme verbale."}, {"nom": "Part Three: Writing (6 pts)", "bareme": 6, "enonce": "Compléter un dialogue où l''on refuse d''aider un ami libérien à tricher (6 réponses), en expliquant les raisons de son honnêteté."}]'::jsonb,
  NULL
)
on conflict (id) do update set
  matiere_id = excluded.matiere_id, type = excluded.type, titre = excluded.titre,
  session = excluded.session, zone = excluded.zone, serie = excluded.serie,
  coefficient = excluded.coefficient, duree = excluded.duree, difficulte = excluded.difficulte,
  parties = excluded.parties, corrige = excluded.corrige;
insert into exercices (id, matiere_id, type, titre, session, zone, serie, coefficient, duree, difficulte, parties, corrige) values (
  'bepc-2025-anglais-zone1',
  'anglais-3eme',
  'examen_national',
  'BEPC 2025 - Langue vivante 1 : Anglais - Zone I (City and Village)',
  2025,
  'I',
  NULL,
  1,
  '2h',
  'moyen',
  '[{"nom": "Part One: Reading Comprehension (8 pts)", "bareme": 8, "enonce": "Texte ''City and Village'' : comparaison entre vie urbaine et vie rurale (avantages/inconvénients de chacune). A) Vocabulary check : choisir le bon sens pour 9 mots. B) Vrai/Faux avec justification (lignes) pour 9 affirmations.", "corrige": "A) 1-a, 2-d, 3-c, 4-b, 5-a, 6-d, 7-d, 8-a, 9-b. B) 2-T(L2-3), 3-T(L4), 4-F(L4-5), 5-T(L7), 6-T(L10-11), 7-F(L11-12), 8-F(L12-13), 9-T(L13-14)."}, {"nom": "Part Two: Language in Use (6 pts)", "bareme": 6, "enonce": "Task 1 : choisir la bonne forme parmi des options entre parenthèses (texte sur les inconvénients du village). Task 2 : compléter un texte à trous sur ville/village (on/in/to/with/of).", "corrige": "Task 1 : 2-don''t have, 3-are, 4-can. Task 2 : 2-to, 3-on, 4-in."}, {"nom": "Part Three: Writing (6 pts)", "bareme": 6, "enonce": "Lettre à une amie nigériane qui veut déménager en ville : identifier 3 avantages de la ville, 3 difficultés, donner son avis sur sa décision (max 12 lignes).", "corrige": "Barème : Layout (2 pts) ; Contenu - 3 avantages, 3 difficultés, avis exprimé (3 pts) ; Mechanics - correction de la langue et cohérence (1 pt)."}]'::jsonb,
  NULL
)
on conflict (id) do update set
  matiere_id = excluded.matiere_id, type = excluded.type, titre = excluded.titre,
  session = excluded.session, zone = excluded.zone, serie = excluded.serie,
  coefficient = excluded.coefficient, duree = excluded.duree, difficulte = excluded.difficulte,
  parties = excluded.parties, corrige = excluded.corrige;
insert into exercices (id, matiere_id, type, titre, session, zone, serie, coefficient, duree, difficulte, parties, corrige) values (
  'bepc-2025-anglais-zone2',
  'anglais-3eme',
  'examen_national',
  'BEPC 2025 - Langue vivante 1 : Anglais - Zone II (How to Integrate Urban Youths)',
  2025,
  'II',
  NULL,
  1,
  '2h',
  'difficile',
  '[{"nom": "Part One: Reading for Comprehension (8 pts)", "bareme": 8, "enonce": "Texte sur les ''Children in Conflict with the Law'' à Abidjan : phénomène de violence urbaine chez les jeunes, causes (exclusion, manque d''opportunités, stigmatisation) et échec des réponses actuelles. A) Vocabulary check : relier 9 mots à leur synonyme. B) 4 questions de compréhension."}, {"nom": "Part Two: Language in Use (6 pts)", "bareme": 6, "enonce": "Task 1 : choisir la bonne forme verbale dans un texte sur les ''microbes''. Task 2 : réécrire 4 phrases à la voix passive en commençant par le mot souligné."}, {"nom": "Part Three: Writing (6 pts)", "bareme": 6, "enonce": "Article pour le magazine TIMES dénonçant le phénomène des ''Children in Conflict with the Law'' : définir le phénomène, décrire leurs actes, suggérer 3 solutions."}]'::jsonb,
  NULL
)
on conflict (id) do update set
  matiere_id = excluded.matiere_id, type = excluded.type, titre = excluded.titre,
  session = excluded.session, zone = excluded.zone, serie = excluded.serie,
  coefficient = excluded.coefficient, duree = excluded.duree, difficulte = excluded.difficulte,
  parties = excluded.parties, corrige = excluded.corrige;
insert into exercices (id, matiere_id, type, titre, session, zone, serie, coefficient, duree, difficulte, parties, corrige) values (
  'bepc-2025-anglais-zone3',
  'anglais-3eme',
  'examen_national',
  'BEPC 2025 - Langue vivante 1 : Anglais - Zone III (Fashion All Over the World)',
  2025,
  'III',
  NULL,
  1,
  '2h',
  'moyen',
  '[{"nom": "Part One: Reading Comprehension (8 pts)", "bareme": 8, "enonce": "Texte sur l''histoire et la mondialisation de la mode (Paris, Londres, Milan comme capitales de la mode). A) Vocabulary check : retrouver dans le texte les mots correspondant à 9 définitions. B) 4 questions de compréhension.", "corrige": "A) 2-collections, 3-afford, 4-designer, 5-garments, 6-brands, 7-wear, 8-bridal, 9-outfits. B) 1) They look to cities like London and Paris (Milan) for their inspiration and to buy the latest trends. 2) The fashion scene changes with every season (4 collections: Spring, Summer, Autumn, Winter). 3) As economies grew and people became more affluent (had more money). 4) Yes, young people and their parents feel very proud of the brands they wear."}, {"nom": "Part Two: Language in Use (6 pts)", "bareme": 6, "enonce": "Task 1 : dialogue à trous sur un défilé de mode (in/at/to). Task 2 : compléter un texte avec des pronoms (theirs/them/their/themselves/they).", "corrige": "Task 1 : 2-in, 3-in, 4-to. Task 2 : 2-them, 3-their, 4-themselves."}, {"nom": "Part Three: Writing (6 pts)", "bareme": 6, "enonce": "Article pour le magazine du club d''anglais décrivant un défilé de mode auquel on a assisté à Accra : lister les participants, décrire leurs tenues, exprimer ses impressions.", "corrige": "Barème : titre de l''article (1 pt) ; liste des participants (1 pt) ; description des vêtements (1 pt) ; sentiments exprimés (1 pt) ; correction de la langue (2 pts)."}]'::jsonb,
  NULL
)
on conflict (id) do update set
  matiere_id = excluded.matiere_id, type = excluded.type, titre = excluded.titre,
  session = excluded.session, zone = excluded.zone, serie = excluded.serie,
  coefficient = excluded.coefficient, duree = excluded.duree, difficulte = excluded.difficulte,
  parties = excluded.parties, corrige = excluded.corrige;
insert into exercices (id, matiere_id, type, titre, session, zone, serie, coefficient, duree, difficulte, parties, corrige) values (
  'bacblanc-2022-fev-pc-serieC',
  'physique-chimie-terminale',
  'examen_national',
  'BAC Blanc Régional (Korhogo) - Physique-Chimie - Série C',
  2022,
  NULL,
  'C',
  5,
  '3h',
  'difficile',
  '[{"nom": "Exercice 1 - Chimie (3 pts)", "bareme": 3, "enonce": "A) Texte à trous sur la préparation d''une solution d''hydroxyde de sodium par dilution (fiole jaugée, bécher, pipette jaugée, propipette...). B) Relier 4 mélanges de solutions (hydroxydes et acides à C=10⁻²mol/L) à leur pH (2 ; 2,2 ; 2,7 ; 12 ; 12,2)."}, {"nom": "Exercice 1 - Physique (2 pts)", "bareme": 2, "enonce": "A) Énoncer le théorème de l''énergie cinétique et le théorème du centre d''inertie. B) Réarranger des mots pour former une phrase correcte sur le champ magnétique d''un solénoïde."}, {"nom": "Exercice 2 (5 pts)", "bareme": 5, "enonce": "Étude du satellite Météosat en orbite autour de la Terre (MS=βMT). 1) Montrer que le mouvement est uniforme ; exprimer VM, ωM, TM en fonction de RT, h, g0 ; calculer ces valeurs. 2) Point d''équigravité E puis satellite géostationnaire au point P. 3) Calculer le temps de survol entre Korhogo et Yamoussoukro (distance 450km). Données : β=1/3.10⁶, RT=6400km, g0=9,8m/s², h=1000km, r=1,5.10⁸km."}, {"nom": "Exercice 3 (5 pts)", "bareme": 5, "enonce": "Filtre de Wien et déflexion magnétique sur des ions zinc ⁶⁴Zn²⁺, ⁶⁶Zn²⁺, ⁶⁸Zn²⁺. A) Accélération dans un champ électrique (calcul de vitesses V1,V2,V3), sélecteur de vitesse (champs E et B croisés), calcul de B, proportions des ions dans le mélange. B) Déflexion magnétique des ions ⁶⁶Zn²⁺ : sens de B2 et distance O''P (l=10cm, D=40cm, B2=0,2T)."}, {"nom": "Exercice 4 (5 pts)", "bareme": 5, "enonce": "Chimie organique : acide gras G (CnH2n+1-COOH, 75% de carbone en masse = acide palmitique). A) Identifier G (masse molaire, n, formule semi-développée). B) Réactions d''estérification avec l''éthanol, action du chlorure de thionyle, calculs de rendement. C) Fabrication du savon : réaction avec le glycérol puis saponification par la soude (Cb=0,1mol/L)."}]'::jsonb,
  NULL
)
on conflict (id) do update set
  matiere_id = excluded.matiere_id, type = excluded.type, titre = excluded.titre,
  session = excluded.session, zone = excluded.zone, serie = excluded.serie,
  coefficient = excluded.coefficient, duree = excluded.duree, difficulte = excluded.difficulte,
  parties = excluded.parties, corrige = excluded.corrige;
insert into exercices (id, matiere_id, type, titre, session, zone, serie, coefficient, duree, difficulte, parties, corrige) values (
  'bacblanc-2022-fev-maths-serieC',
  'mathematiques-terminale',
  'examen_national',
  'BAC Blanc Régional (Korhogo) - Mathématiques - Série C',
  2022,
  NULL,
  'C',
  5,
  '4h',
  'difficile',
  '[{"nom": "Exercice 1 (2 pts)", "bareme": 2, "enonce": "Vrai/Faux : ensemble de points M tel que 2MA²+MB²+MC²=-4 est un cercle ; barycentre G appartenant à la droite (AI) ; primitive de x↦1/(x·lnx) ; équation g(x)=3 admise unique solution pour g strictement décroissante avec g(-3)=2, g(5)=-7."}, {"nom": "Exercice 2 (2 pts)", "bareme": 2, "enonce": "QCM (une réponse parmi 3) : ensemble de définition de f(x)=ln((2-x)/(x+4)) ; ensemble solution de ln(ex)<ln(2-x) ; limite de f(x) en +∞ sachant 1/x<f(x)-3<(x+1)/x² ; ensemble des points M tels que ‖-2MA+MB+3MC‖=2‖MA‖ pour G barycentre de (A,-2),(B,1),(C,3)."}, {"nom": "Exercice 3 (3 pts)", "bareme": 3, "enonce": "a entier >1, n entier non nul. 1) Démontrer par récurrence que x=1̄1̄...1̄(a) (n chiffres) = (aⁿ-1)/(a-1). 2) Écriture de y=2ⁿ-1 en base 2. 3) z=1̄1̄1̄1̄1̄(2) et t=1̄1̄1̄1̄1̄1̄1̄1̄1̄1̄(2) : écrire en décimal et démontrer que z divise t."}, {"nom": "Exercice 4 (3 pts)", "bareme": 3, "enonce": "Nombre complexe u=x+iy. 1) Équation (Eu): z²-(2u-iū)z-2iuū=0, discriminant et résolution. 2) Plan complexe : points A(zA=2i), M1(zM1=2u), M2(zM2=-iū). Ensemble (H) des points M d''affixe u tels que A,M1,M2 alignés : équation cartésienne x²+2x-y²+y=0, nature (hyperbole), excentricité, centre, sommet, foyer. 3) Construire (H)."}, {"nom": "Exercice 5 (5 pts)", "bareme": 5, "enonce": "Étude de f(x)=x(√(e^(2/x))-1) sur ]0;+∞[, courbe (C). Partie A : g(x)=1-x-e^(-2x) sur [0;+∞[, limite en +∞, variations, unique solution α∈[ln2/2;+∞[ avec 0,79<α<0,80, signe de g. Partie B : dérivée de f, sens de variation, encadrement 1+u≤eᵘ≤1+u+e/2·u² pour en déduire f(x)≥√(2x) et la limite de f en +∞, tableau de variations, tracé de (C)."}, {"nom": "Exercice 6 (5 pts)", "bareme": 5, "enonce": "Problème 3D (boutique de Souleymane à Korhogo) : dalle contenue dans un plan (Q) paramétré, plaque publicitaire dans l''ensemble (S) des points M tels que MA²+MA·MB-2MA·MC=6 avec A(-1;-2;1), B(5;0;1), C(1;2;-1). Lampadaire au milieu I de [AB]. Calculer la distance entre le lampadaire et la droite (Δ)=(Q)∩(S)."}]'::jsonb,
  NULL
)
on conflict (id) do update set
  matiere_id = excluded.matiere_id, type = excluded.type, titre = excluded.titre,
  session = excluded.session, zone = excluded.zone, serie = excluded.serie,
  coefficient = excluded.coefficient, duree = excluded.duree, difficulte = excluded.difficulte,
  parties = excluded.parties, corrige = excluded.corrige;
insert into exercices (id, matiere_id, type, titre, session, zone, serie, coefficient, duree, difficulte, parties, corrige) values (
  'bacblanc-2022-fev-svt-serieC',
  'svt-terminale',
  'examen_national',
  'BAC Blanc Régional (Korhogo) - Sciences de la Vie et de la Terre - Série C',
  2022,
  NULL,
  'C',
  2,
  '3h',
  'difficile',
  '[{"nom": "Exercice 1 (4 pts)", "bareme": 4, "enonce": "Partie A : schéma de répartition des ions Na+/K+ de part et d''autre de la membrane d''un axone de calmar au repos - vérifier 8 annotations (canaux, pompe ionique, ATP/ADP). Partie B : associer 4 processus métaboliques (fermentation, phosphocréatine, myokinase, respiration) à leur voie de régénération (rapide/lente) et à l''équation biochimique correspondante."}, {"nom": "Exercice 2 (4 pts)", "bareme": 4, "enonce": "Partie A : texte à trous sur les mécanismes de l''immunité spécifique (lymphocytes B et T, interleukines, immunoglobulines, réaction à médiation humorale et cellulaire, « baiser mortel »). Partie B : classer les effets des drogues (hyperexcitabilité, insensibilité, récepteurs bloqués...) en excitatrices/inhibitrices."}, {"nom": "Exercice 3 (6 pts)", "bareme": 6, "enonce": "Étude de greffes de peau chez la souris (3 expériences : autogreffe acceptée, allogreffe rejetée en 1-2 semaines, allogreffe reconduite un mois plus tard rejetée en 3 jours - rejet accéléré). 1) Identifier les types de greffes. 2) Analyser les résultats. 3) Interpréter (mémoire immunitaire). 4) Conclure."}, {"nom": "Exercice 4 (6 pts)", "bareme": 6, "enonce": "Mode d''action des drogues sur la dopamine. Expérience 1 : injection de cocaïne, concentration de dopamine extracellulaire mesurée (graphique, hausse nette lot 2 à T1). Expérience 2 : stimulation d''un neurone excitateur pré-synaptique, fréquence de PA et quantité de dopamine libérée/recapturée (tableau, recapture diminuée lot 2). 1) Analyser les résultats des deux expériences. 2) Interpréter (la cocaïne bloque la recapture de la dopamine). 3) Conclure."}]'::jsonb,
  NULL
)
on conflict (id) do update set
  matiere_id = excluded.matiere_id, type = excluded.type, titre = excluded.titre,
  session = excluded.session, zone = excluded.zone, serie = excluded.serie,
  coefficient = excluded.coefficient, duree = excluded.duree, difficulte = excluded.difficulte,
  parties = excluded.parties, corrige = excluded.corrige;
insert into exercices (id, matiere_id, type, titre, session, zone, serie, coefficient, duree, difficulte, parties, corrige) values (
  'bacblanc-2022-fev-hg-seriesACD',
  'histoire-geographie-terminale',
  'examen_national',
  'BAC Blanc Régional (Korhogo) - Histoire-Géographie - Séries A1-A2-C-D',
  2022,
  NULL,
  'A1-A2-C-D',
  3,
  '3h30',
  'difficile',
  '[{"nom": "1ère partie - Exercice 1 : Histoire (obligatoire)", "bareme": 0, "enonce": "QCM à choisir la bonne réponse : date/initiateur de l''Ostpolitik (Willy Brandt, 1969) ; début de la Coexistence Pacifique (1953/1959/1985) ; date de destruction du mur de Berlin (09/11/1989)."}, {"nom": "1ère partie - Exercice 2 : Géographie (obligatoire)", "bareme": 0, "enonce": "Construire un diagramme circulaire (rayon 5cm) à partir d''un tableau des exportations ivoiriennes de café et cacao (produits bruts/transformés) en 2015."}, {"nom": "2ème partie - Exercice 1 : Dissertation d''Histoire (obligatoire)", "bareme": 0, "enonce": "Sujet : « La deuxième crise de Berlin. »"}, {"nom": "2ème partie - Exercice 2 : Géographie (au choix)", "bareme": 0, "enonce": "Sujet 1 (commentaire de document, 7 pts) : texte sur la croissance du PIB ivoirien en 2012 (9,8%, secteur tertiaire moteur, grande distribution) - dégager l''idée générale, expliquer un passage souligné, montrer les obstacles au commerce ivoirien. Sujet 2 (situation d''évaluation, 7 pts) : débat sur le développement économique de la CI attribué à la générosité du milieu naturel - identifier le problème, expliquer le passage, discuter si le développement ne repose que sur les atouts naturels."}]'::jsonb,
  NULL
)
on conflict (id) do update set
  matiere_id = excluded.matiere_id, type = excluded.type, titre = excluded.titre,
  session = excluded.session, zone = excluded.zone, serie = excluded.serie,
  coefficient = excluded.coefficient, duree = excluded.duree, difficulte = excluded.difficulte,
  parties = excluded.parties, corrige = excluded.corrige;
insert into exercices (id, matiere_id, type, titre, session, zone, serie, coefficient, duree, difficulte, parties, corrige) values (
  'bacblanc-2022-fev-francais-seriesACD',
  'francais-terminale',
  'examen_national',
  'BAC Blanc Régional (Korhogo) - Français - Séries A-C-D',
  2022,
  NULL,
  'A-C-D',
  2,
  '4h',
  'difficile',
  '[{"nom": "Premier sujet - Commentaire composé", "bareme": 20, "enonce": "Extrait d''Afrika Ba''a de Rémy Médou Mvomo (1969) : description du quartier « Hawa » à Nécroville et portrait du jeune Maire. Consigne : montrer comment l''auteur présente le quartier et rend compte de la personnalité du Maire. Barème : Pertinence 8pts, Correction de langue 6pts, Cohérence sémantique 4pts, Originalité 2pts."}, {"nom": "Deuxième sujet - Dissertation littéraire", "bareme": 20, "enonce": "Citation sur Les Misérables de Victor Hugo : « Ce qu''il faut à la civilisation... c''est une littérature de peuple. » Expliquer et discuter cette assertion avec des exemples précis d''œuvres lues ou étudiées. Même barème que le premier sujet."}]'::jsonb,
  NULL
)
on conflict (id) do update set
  matiere_id = excluded.matiere_id, type = excluded.type, titre = excluded.titre,
  session = excluded.session, zone = excluded.zone, serie = excluded.serie,
  coefficient = excluded.coefficient, duree = excluded.duree, difficulte = excluded.difficulte,
  parties = excluded.parties, corrige = excluded.corrige;
insert into exercices (id, matiere_id, type, titre, session, zone, serie, coefficient, duree, difficulte, parties, corrige) values (
  'bacblanc-2022-fev-philo-seriesCD',
  'philosophie-terminale',
  'examen_national',
  'BAC Blanc Régional (Korhogo) - Philosophie - Séries C-D',
  2022,
  NULL,
  'C-D',
  2,
  '4h',
  'difficile',
  '[{"nom": "Exercice 1 - obligatoire (4 pts)", "bareme": 4, "enonce": "Relier chaque citation à son auteur (Descartes, Spinoza, Freud, Garaudy). Compléter un texte à trous sur la conscience/l''inconscient avec : liberté, responsabilité, conscience, penser, inconscient, Sigmund Freud."}, {"nom": "Exercice 2 - au choix (16 pts)", "bareme": 16, "enonce": "Dissertation : « L''État est-il un mal nécessaire ? » — OU — Commentaire de texte philosophique (David Hume, Traité de la nature humaine) sur les avantages de la société pour l''individu."}]'::jsonb,
  NULL
)
on conflict (id) do update set
  matiere_id = excluded.matiere_id, type = excluded.type, titre = excluded.titre,
  session = excluded.session, zone = excluded.zone, serie = excluded.serie,
  coefficient = excluded.coefficient, duree = excluded.duree, difficulte = excluded.difficulte,
  parties = excluded.parties, corrige = excluded.corrige;
insert into exercices (id, matiere_id, type, titre, session, zone, serie, coefficient, duree, difficulte, parties, corrige) values (
  'bacblanc-2022-avr-philo-serieA1A2',
  'philosophie-terminale',
  'examen_national',
  'BAC Blanc Régional (Boundiali) - Philosophie - Série A1-A2',
  2022,
  NULL,
  'A1-A2',
  5,
  '4h',
  'difficile',
  '[{"nom": "Exercice 1 - obligatoire (4 pts)", "bareme": 4, "enonce": "Vrai/Faux sur 4 doctrines religieuses (déisme, polythéisme, fanatisme religieux, panthéisme). Compléter un texte sur les branches de la philosophie (sagesse, métaphysique, médecine, philosophie) inspiré de Descartes (l''arbre de la philosophie)."}, {"nom": "Exercice 2 - au choix (16 pts)", "bareme": 16, "enonce": "Dissertation : « L''idée d''une humanité inférieure est-elle concevable ? » — OU — Commentaire de texte philosophique (Friedrich Hegel, Propédeutique philosophique) sur l''état de nature et la nécessité de la société civile."}]'::jsonb,
  NULL
)
on conflict (id) do update set
  matiere_id = excluded.matiere_id, type = excluded.type, titre = excluded.titre,
  session = excluded.session, zone = excluded.zone, serie = excluded.serie,
  coefficient = excluded.coefficient, duree = excluded.duree, difficulte = excluded.difficulte,
  parties = excluded.parties, corrige = excluded.corrige;
insert into exercices (id, matiere_id, type, titre, session, zone, serie, coefficient, duree, difficulte, parties, corrige) values (
  'bacblanc-2022-avr-anglais-serieA2',
  'anglais-terminale',
  'examen_national',
  'BAC Blanc Régional (Boundiali) - Anglais - Série A2 (Reproductive Technology)',
  2022,
  NULL,
  'A2',
  2,
  '3h',
  'difficile',
  '[{"nom": "Part One: Reading (40%)", "bareme": 40, "enonce": "Texte ''Reproductive Technology'' : avancées scientifiques (échographie, FIV, bébés sur-mesure, mères porteuses, clonage) et questions éthiques (« Are we playing God? »). A) Vocabulary check (11 mots/expressions à retrouver dans le texte). B) 10 questions de compréhension."}, {"nom": "Part Two: Language in Use (30%)", "bareme": 30, "enonce": "Lettre de Levi V. Perry (père endeuillé) sur la persévérance : compléter 11 blancs avec les mots proposés (emphasized, siblings, succeed, whenever, climbed, encountered, as, from, get over, on, amazing)."}, {"nom": "Part Three: Writing (30%)", "bareme": 30, "enonce": "Au choix : Task 1 - donner son opinion sur les technologies reproductives (vocabulaire fourni : FIV, échographies, sélection du sexe, mères porteuses). Task 2 - dialogue (25 lignes max) pour convaincre un ami nigérian de l''importance de l''impression 3D et des nanotechnologies."}]'::jsonb,
  NULL
)
on conflict (id) do update set
  matiere_id = excluded.matiere_id, type = excluded.type, titre = excluded.titre,
  session = excluded.session, zone = excluded.zone, serie = excluded.serie,
  coefficient = excluded.coefficient, duree = excluded.duree, difficulte = excluded.difficulte,
  parties = excluded.parties, corrige = excluded.corrige;
insert into exercices (id, matiere_id, type, titre, session, zone, serie, coefficient, duree, difficulte, parties, corrige) values (
  'bacblanc-2022-avr-allemandLV1-serieA2',
  'allemand-terminale',
  'examen_national',
  'BAC Blanc Régional (Boundiali) - Allemand LV1 - Série A2 (Schulsport im Abseits)',
  2022,
  NULL,
  'A2',
  3,
  '3h',
  'moyen',
  '[{"nom": "Texte", "bareme": 0, "enonce": "« Schulsport im Abseits? » : pourquoi le sport scolaire est délaissé par manque de moyens, son importance pour la santé et son rôle social (lutte contre la violence)."}, {"nom": "I. Textverständnis (8 pts)", "bareme": 8, "enonce": "A) Richtig/Falsch (3 affirmations). B) Relier des propositions (schulsport/fitness ; Informatikunterricht/ordinateur ; négligence du sport/santé). C) Répondre à 4 questions (titre alternatif, problème traité, importance du sport, avis personnel)."}, {"nom": "II. Sprachkompetenz (8 pts)", "bareme": 8, "enonce": "A) Vocabulaire : antonymes, formation de noms avec article. B) Grammaire : pronoms relatifs, mise au parfait. C) Traduction français/allemand."}, {"nom": "III. Freie Produktion (4 pts)", "bareme": 4, "enonce": "Commentaire Facebook à un correspondant allemand qui refuse de faire du sport : citer deux avantages du sport et deux disciplines qu''il pourrait pratiquer facilement."}]'::jsonb,
  NULL
)
on conflict (id) do update set
  matiere_id = excluded.matiere_id, type = excluded.type, titre = excluded.titre,
  session = excluded.session, zone = excluded.zone, serie = excluded.serie,
  coefficient = excluded.coefficient, duree = excluded.duree, difficulte = excluded.difficulte,
  parties = excluded.parties, corrige = excluded.corrige;
insert into exercices (id, matiere_id, type, titre, session, zone, serie, coefficient, duree, difficulte, parties, corrige) values (
  'bacblanc-2022-avr-allemandLV2-serieA2',
  'allemand-terminale',
  'examen_national',
  'BAC Blanc Régional (Boundiali) - Allemand LV2 - Série A2 (drogue et addiction)',
  2022,
  NULL,
  'A2',
  2,
  '3h',
  'difficile',
  '[{"nom": "Texte", "bareme": 0, "enonce": "Texte sur la consommation d''alcool et de drogues chez les jeunes en Allemagne (entrée dans l''addiction via l''alcool/nicotine, cannabis comme première drogue illégale, nécessité de consulter un centre de conseil ou pédopsychiatre)."}, {"nom": "I. Textverständnis (8 pts)", "bareme": 8, "enonce": "A) Retrouver les phrases du texte correspondant à 3 affirmations reformulées. B) Répondre à 4 questions (sujet du texte, entrée dans l''addiction, première drogue illégale, réaction face à un enfant consommateur)."}, {"nom": "II. Sprachkompetenz (8 pts)", "bareme": 8, "enonce": "A) Vocabulaire : dérivation nominale, synonymes, mots composés. B) Grammaire : plus-que-parfait, discours indirect. C) Traduction."}, {"nom": "III. Freie Produktion (4 pts)", "bareme": 4, "enonce": "Conférence au club d''allemand sur la hausse de la consommation d''alcool/drogue au lycée : citer les causes et les effets, proposer des solutions et mesures (5-8 lignes)."}]'::jsonb,
  NULL
)
on conflict (id) do update set
  matiere_id = excluded.matiere_id, type = excluded.type, titre = excluded.titre,
  session = excluded.session, zone = excluded.zone, serie = excluded.serie,
  coefficient = excluded.coefficient, duree = excluded.duree, difficulte = excluded.difficulte,
  parties = excluded.parties, corrige = excluded.corrige;
insert into exercices (id, matiere_id, type, titre, session, zone, serie, coefficient, duree, difficulte, parties, corrige) values (
  'bacblanc-2022-avr-maths-serieA2',
  'mathematiques-terminale',
  'examen_national',
  'BAC Blanc Régional (Boundiali) - Mathématiques - Série A2',
  2022,
  NULL,
  'A2',
  2,
  '2h',
  'moyen',
  '[{"nom": "Exercice 1", "bareme": 0, "enonce": "Vrai/Faux : limite à l''infini d''un polynôme ; somme de limites -∞ ; propriété du logarithme ln(a×b) ; calcul de ln(64)-ln(8)=3ln(2)."}, {"nom": "Exercice 2", "bareme": 0, "enonce": "QCM (une réponse parmi 3) : parité d''une fonction (f(x)=-f(-x)) ; asymptote verticale x=-3 ; équation de la tangente en un point a ; calcul de e^(ln2+ln3)/e^(ln3-ln4)."}, {"nom": "Exercice 3", "bareme": 0, "enonce": "Probabilités : disquaire avec 1365 disques (Rap/Reggae/Zouglou, français/langues nationales). 1) Montrer que 740 disques sont en français. 2) Compléter le tableau à double entrée. 3-5) Calculer P(A), P(B), P(A∩B), P(A∪B), et une probabilité conditionnelle."}, {"nom": "Exercice 4", "bareme": 0, "enonce": "Étude de f(x)=(x²-x+4)/x sur ℝ\\{0}, courbe (C). Limites en ±∞, forme f(x)=x-1+4/x, asymptotes (verticale (OJ), oblique y=x-1), centre de symétrie K(0;-1), dérivée, tableau de variations, tableau de valeurs et tracé de (C)."}, {"nom": "Exercice 5", "bareme": 0, "enonce": "Bénéfice B(x)=7x-x·ln(x) d''une société pour x∈[100;600] produits/jour. Déterminer le nombre de produits pour lequel le bénéfice est maximal (donnée : e⁶=404)."}]'::jsonb,
  NULL
)
on conflict (id) do update set
  matiere_id = excluded.matiere_id, type = excluded.type, titre = excluded.titre,
  session = excluded.session, zone = excluded.zone, serie = excluded.serie,
  coefficient = excluded.coefficient, duree = excluded.duree, difficulte = excluded.difficulte,
  parties = excluded.parties, corrige = excluded.corrige;
insert into exercices (id, matiere_id, type, titre, session, zone, serie, coefficient, duree, difficulte, parties, corrige) values (
  'bacblanc-2022-avr-francais-seriesACD',
  'francais-terminale',
  'examen_national',
  'BAC Blanc Régional (Boundiali) - Français - Séries A-C-D',
  2022,
  NULL,
  'A-C-D',
  2,
  '4h',
  'difficile',
  '[{"nom": "Premier sujet - Résumé de texte argumentatif", "bareme": 20, "enonce": "Texte « Femmes, le palmarès des libertés » de Marwane Ben Yamed (Jeune Afrique, 2010, 655 mots) sur la condition des femmes au Maghreb et au Moyen-Orient (rapport Freedom House). I) Questions (4pts) : conclusion du rapport, thèse de l''auteur. II) Résumé au 1/4 du volume, marge ±10% (8pts). III) Production écrite (8pts) : étayer l''idée que l''éducation est le premier moyen de l''émancipation de la femme."}, {"nom": "Deuxième sujet - Commentaire composé", "bareme": 20, "enonce": "Poème « Le blues de l''Afrique » de Sophie Heidi Kam (2004) : l''Afrique parle à la première personne de ses souffrances (guerre, dettes, dépendance). Consigne : montrer comment la poétesse dépeint une société africaine minée par la souffrance et exprime son sentiment, sans dissocier fond et forme."}, {"nom": "Troisième sujet - Dissertation littéraire", "bareme": 20, "enonce": "Citation d''André Brink (Le Monde, 1984) : « La vocation essentielle de l''écrivain réside dans une croisade impitoyable contre l''hypocrisie, la dissimulation et le mensonge. » Expliquer et discuter avec des œuvres lues ou étudiées."}]'::jsonb,
  NULL
)
on conflict (id) do update set
  matiere_id = excluded.matiere_id, type = excluded.type, titre = excluded.titre,
  session = excluded.session, zone = excluded.zone, serie = excluded.serie,
  coefficient = excluded.coefficient, duree = excluded.duree, difficulte = excluded.difficulte,
  parties = excluded.parties, corrige = excluded.corrige;
insert into exercices (id, matiere_id, type, titre, session, zone, serie, coefficient, duree, difficulte, parties, corrige) values (
  'bacblanc-2022-avr-hg-seriesABCD',
  'histoire-geographie-terminale',
  'examen_national',
  'BAC Blanc Régional (Boundiali) - Histoire-Géographie - Séries A-B-C-D',
  2022,
  NULL,
  'A-B / C-D',
  3,
  '3h30',
  'difficile',
  '[{"nom": "1ère partie - Exercice 1 : Histoire (6 pts)", "bareme": 6, "enonce": "Texte à trous sur le monde après 1991 (effondrement de l''URSS, hégémonie américaine, attentats de 2001, montée de la Chine, monde multipolaire, Russie passerelle Asie-Europe)."}, {"nom": "1ère partie - Exercice 2 : Géographie (6 pts)", "bareme": 6, "enonce": "Vrai/Faux sur la Corée du Sud (relief, fleuves, population 2020, structure par âge, capitalisme d''État, taux d''alphabétisation)."}, {"nom": "2ème partie - Exercice 1 : Dissertation d''Histoire (obligatoire, 7 pts)", "bareme": 7, "enonce": "Sujet : « Les facteurs de la coexistence pacifique. »"}, {"nom": "2ème partie - Exercice 2 : Géographie (au choix, 7 pts)", "bareme": 7, "enonce": "Sujet 1 (commentaire de document) : tableau des exportations/importations ivoiriennes 2000-2005 - construire la courbe de la balance commerciale, la commenter, proposer des solutions. Sujet 2 (situation d''évaluation) : article sur le retard de l''industrialisation ivoirienne - identifier le sujet, expliquer un passage, discuter le défi de la transformation des matières premières agricoles."}]'::jsonb,
  NULL
)
on conflict (id) do update set
  matiere_id = excluded.matiere_id, type = excluded.type, titre = excluded.titre,
  session = excluded.session, zone = excluded.zone, serie = excluded.serie,
  coefficient = excluded.coefficient, duree = excluded.duree, difficulte = excluded.difficulte,
  parties = excluded.parties, corrige = excluded.corrige;
insert into exercices (id, matiere_id, type, titre, session, zone, serie, coefficient, duree, difficulte, parties, corrige) values (
  'bacblanc-2022-avr-espagnol-serieA2',
  'espagnol-terminale',
  'examen_national',
  'BAC Blanc Régional (Boundiali) - Espagnol LV1 - Série A2 (Violencia contra mujeres y niñas)',
  2022,
  NULL,
  'A2',
  2,
  '3h',
  'difficile',
  '[{"nom": "Texte", "bareme": 0, "enonce": "Discours de Michelle Bachelet (ONU Mujeres, 2011) sur la violence contre les femmes et les filles dans le monde (mariages forcés, mutilations génitales, trafic, plan d''action en 16 mesures)."}, {"nom": "A. Comprensión (6 pts)", "bareme": 6, "enonce": "I) Relier 4 éléments à leur suite logique. II) Vrai/Faux sur 4 énoncés. III) Trouver dans le texte le synonyme de 4 expressions (décennies, une faute, obtenir, fortifier)."}, {"nom": "B. Uso de la lengua (3 pts)", "bareme": 3, "enonce": "Remplacer 3 expressions soulignées sans changer le sens. Conjuguer à la première personne du singulier une phrase sur l''engagement d''ONU Mujeres."}, {"nom": "C. Producción (11 pts)", "bareme": 11, "enonce": "1) Quel problème évoque le texte ? 2) Comment ONU Mujeres compte-t-il lutter contre la violence ? 3) Avis sur la nécessité d''impliquer tout le monde (justifié). 4) Restitution à des camarades après une conférence : deux raisons de la persistance de la violence, expression de sa désapprobation."}]'::jsonb,
  NULL
)
on conflict (id) do update set
  matiere_id = excluded.matiere_id, type = excluded.type, titre = excluded.titre,
  session = excluded.session, zone = excluded.zone, serie = excluded.serie,
  coefficient = excluded.coefficient, duree = excluded.duree, difficulte = excluded.difficulte,
  parties = excluded.parties, corrige = excluded.corrige;

-- Total : 16 matières, 26 sujets importés.