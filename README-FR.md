# STUDY OS — Rayane Filali

Application personnelle d'organisation scolaire pour le programme marocain de **1BAC Sciences Mathématiques (2026–2027)**. Le projet est une vraie application React + TypeScript, avec persistance locale, connexion cloud facultative via Supabase/PostgreSQL, interface responsive et PWA installable.

> **À savoir :** le projet contient toutes les matières et tous les intitulés de chapitres présents dans le cahier des charges fourni. Les pourcentages commencent à 0 : aucune progression fictive n'est injectée. Les cours détaillés, corrections, vidéos et ressources externes ne sont pas artificiellement inventés ; tu peux ajouter des liens vérifiés et tes notes depuis chaque fiche de leçon.

## 1. Prérequis

- Node.js **20 ou plus récent** (Node 22/24 convient).
- npm (fourni avec Node.js).
- Un navigateur récent (Chrome, Edge, Firefox ou Safari).
- Facultatif : un compte Supabase pour la synchronisation entre plusieurs appareils.

## 2. Installation sur Windows

1. Décompresse `study-os-rayane.zip` dans un dossier, par exemple `C:\StudyOS`.
2. Ouvre ce dossier dans VS Code.
3. Dans VS Code : **Terminal → New Terminal**.
4. Exécute :

```powershell
npm install
npm run dev
```

5. Ouvre l’adresse affichée dans le terminal, normalement `http://localhost:5173`.

Pour arrêter le serveur : `Ctrl + C` dans le terminal.

## 3. Utilisation immédiate — mode local

Aucune base de données externe n'est nécessaire pour commencer. Au premier lancement, Study OS initialise automatiquement :

- ton profil « Rayane Filali » ;
- les 7 matières autorisées ;
- les chapitres dans l'ordre de ton cahier des charges ;
- le backlog des leçons que tu as demandé de reporter ;
- l'emploi du temps scolaire ;
- le calendrier indicatif fourni dans ton document.

Les changements sont conservés dans le stockage local du navigateur (`localStorage`). Ils restent disponibles après fermeture et réouverture du navigateur sur le même appareil et dans le même profil navigateur.

**Important :** le mode local ne synchronise pas automatiquement ton téléphone et ton PC. Pour cela, configure Supabase à l'étape 4.

## 4. Activer la base de données cloud (PC ↔ téléphone)

### A. Créer le projet Supabase

1. Crée un projet sur [https://supabase.com](https://supabase.com).
2. Dans **Project Settings → API**, copie :
   - `Project URL` ;
   - `anon / publishable key` (clé publique destinée au client).
3. Dans **SQL Editor**, ouvre une nouvelle requête, colle le contenu de `supabase/schema.sql`, puis exécute-le.
4. Dans **Authentication → Providers → Email**, garde le fournisseur Email activé.
5. Dans **Authentication → URL Configuration**, ajoute l’URL locale `http://localhost:5173` aux URL autorisées. Après déploiement, ajoute aussi le domaine de production.

### B. Ajouter les variables d'environnement

1. À la racine du projet, copie `.env.example` et nomme la copie `.env.local`.
2. Ouvre `.env.local` et complète :

```env
VITE_SUPABASE_URL=https://TON-PROJET.supabase.co
VITE_SUPABASE_ANON_KEY=TA_CLE_PUBLIQUE_SUPABASE
```

3. Arrête puis relance Vite :

```powershell
Ctrl + C
npm run dev
```

4. Va dans **Profil & réglages → Synchronisation cloud**.
5. Crée ton compte avec ton e-mail et un mot de passe robuste, puis connecte-toi.
6. La sauvegarde Study OS est alors enregistrée dans `public.study_os_state`.

La clé `service_role` Supabase ne doit **jamais** être ajoutée à `.env.local` ni au frontend. Seule la clé publique `anon/publishable` est utilisée. La table applique des politiques **Row Level Security (RLS)** : chaque compte authentifié ne peut lire et modifier que sa propre ligne.

### C. Synchronisation sur le téléphone

Une fois l'application déployée sur une URL accessible publiquement, ouvre exactement cette même URL sur le téléphone, connecte-toi avec le même compte Supabase et ajoute l'application à l'écran d'accueil depuis le menu du navigateur.

> La synchronisation cloud est une sauvegarde d'état complet avec une stratégie simple « dernière sauvegarde envoyée ». Évite de modifier simultanément la même donnée sur deux appareils hors connexion ; reconnecte les appareils avant de continuer pour récupérer l'état le plus récent. Le mode cloud est optionnel.

## 5. Construire et tester la version de production

```powershell
npm run typecheck
npm run build
npm run preview
```

Si `npm run build` réussit, les fichiers optimisés sont générés dans `dist/`.

## 6. Déploiement

Le projet peut être déployé sur Vercel, Netlify ou un hébergeur statique compatible Vite.

Réglages de build habituels :

- Build command : `npm run build`
- Output directory : `dist`
- Variables d'environnement : `VITE_SUPABASE_URL` et `VITE_SUPABASE_ANON_KEY`

Après déploiement, ajoute le domaine final dans **Supabase → Authentication → URL Configuration**.

## 7. Fonctionnalités présentes

- Dashboard avec compte à rebours du régional, XP/niveau, streak, tâches du jour, progression par matière et événements.
- Planning : créer, modifier, terminer et supprimer des tâches ; filtres Aujourd'hui / Toutes / En retard / Terminées.
- Génération de propositions de séances pour le lendemain, en tenant compte des journées d'école courtes ou longues et des leçons peu maîtrisées / reportées.
- Matières : programme importé, fiche individuelle, notes, liens de ressources, suivi mesurable de maîtrise.
- Maîtrise : 20 % objectifs du cours, 40 % exercices, 25 % tests/QCM, 15 % révisions espacées.
- Backlog visible et conservé ; une leçon sort de la liste de rattrapage quand sa maîtrise atteint 60 %.
- Calendrier mensuel, ajout/modification/suppression d'événements, tâches et examens visibles.
- Examens personnels, chapitres concernés, objectif de note, note obtenue, indicateur de préparation.
- Focus : minuteur 25/45/50/60 minutes, pause/reprise, association à une matière/leçon, journal de séances et XP.
- Progression : temps total, temps par semaine, leçons maîtrisées, backlog, maîtrise par matière.
- Profil, paramètres, thème clair/sombre/système, objectif quotidien.
- Export/import JSON de toutes les données.
- Mode local sans configuration, cloud optionnel, interface mobile et desktop, manifest PWA et service worker de base.

## 8. Données et dates

- Le programme des matières/chapitres est importé depuis ton fichier de consignes (129 leçons au total dans la version initiale).
- Le planning scolaire utilise tes horaires : lundi/mercredi 08:00–12:00 ; mardi/jeudi/vendredi 08:00–18:00 ; week-end libre.
- Le régional (session normale 28–29 mai 2027, préparation 24–27 mai, rattrapage 28–29 juin et résultats le 8 juillet) est préchargé selon la décision ministérielle n° 047.26. Les périodes de vacances et de contrôles sont aussi inscrites. Les fêtes lunaires (Aïd Al-Fitr, Aïd Al-Adha et 1er Moharram) sont intégrées avec un statut **« à confirmer »** : leur date exacte dépend de l’observation lunaire et de l’annonce officielle.
- Le compte à rebours et les clés de journée utilisent explicitement le fuseau `Africa/Casablanca`, même si le fuseau système de l’appareil est différent.

## 9. Dépannage

**`npm` n'est pas reconnu** : réinstalle Node.js depuis [https://nodejs.org](https://nodejs.org), puis ferme et rouvre le terminal.

**Erreur PowerShell d'exécution de scripts** : essaie le terminal `Command Prompt` dans VS Code, ou ouvre PowerShell et exécute `npm.cmd install` puis `npm.cmd run dev`.

**Le cloud affiche une erreur** : vérifie l'URL et la clé publique dans `.env.local`, que `schema.sql` a bien été exécuté, et que l'utilisateur est connecté. Redémarre le serveur après une modification de `.env.local`.

**Je ne retrouve pas mes données sur un autre appareil** : assure-toi d'être connecté au même compte Supabase. Les données du mode local ne quittent pas l'appareil tant que la connexion cloud n'est pas configurée.

**Tu veux restaurer une sauvegarde** : ouvre Profil & réglages → Sauvegarde & données → Importer une sauvegarde, puis sélectionne un fichier JSON exporté précédemment.

## 10. Structure du projet

```text
study-os/
├─ public/
│  ├─ manifest.webmanifest
│  ├─ study-icon.svg
│  └─ sw.js
├─ src/
│  ├─ data/curriculum.ts      # programme et données initiales
│  ├─ lib/supabase.ts         # connexion et lecture/écriture cloud
│  ├─ lib/utils.ts            # calculs de maîtrise, XP, streak, dates
│  ├─ App.tsx                 # écrans et interactions
│  ├─ main.tsx
│  ├─ styles.css
│  └─ types.ts
├─ supabase/schema.sql        # base PostgreSQL et RLS
├─ .env.example
├─ package.json
└─ README-FR.md
```

## 11. Limites connues et prochaines améliorations

Cette version constitue une base d'application fonctionnelle et exécutable : CRUD des tâches/examens/événements, suivi de progression, minuteur, sauvegarde et synchronisation cloud sont implémentés. Ce n'est pas encore un LMS avec une bibliothèque de cours rédigés et des corrections pour chaque chapitre : chaque leçon contient maintenant une fiche structurée à compléter (cours, exercices, corrections, résumé, notes et ressources). Les contenus détaillés, corrections, QCM et vidéos doivent être créés/ajoutés à partir de sources pédagogiques vérifiées. La génération du planning est une première heuristique et doit être enrichie avec la gestion des conflits horaires, la répétition espacée automatique et un vrai moteur de priorisation. La synchronisation repose actuellement sur un document JSON par utilisateur et non sur des tables relationnelles séparées pour chaque tâche/session.

Le code est volontairement transparent sur ces limites afin de ne pas afficher de fausses ressources ni de fausses statistiques.
