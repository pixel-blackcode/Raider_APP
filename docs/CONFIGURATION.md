# Configuration

## 1. Outils

| Outil | Version | Usage |
| --- | --- | --- |
| Flutter | 3.47.x stable (Dart 3.13) | Application |
| Android Studio + SDK Android | récent | Builds Android |
| Xcode (macOS uniquement) | récent | Builds iOS |
| Supabase CLI | récent | Migrations, instance locale (optionnel) |
| Docker | récent | Supabase local / vérification des migrations (optionnel) |

Identifiants d'application provisoires : `com.ridergroup.rider_group` (Android `applicationId` et iOS bundle id). **À confirmer avant toute publication** : ils ne pourront plus changer une fois l'application publiée sur les stores.

## 2. Variables d'environnement

Les valeurs sont injectées à la compilation avec `--dart-define-from-file`. Les fichiers `env/*.json` sont ignorés par Git, à l'exception de `env/example.json`.

| Variable | Obligatoire | Description |
| --- | --- | --- |
| `APP_ENV` | non (`dev`) | `dev`, `staging` ou `prod`. |
| `SUPABASE_URL` | oui pour le mode en ligne | `https://<project-ref>.supabase.co`. HTTP n'est accepté que pour `localhost`, `127.0.0.1` et `10.0.2.2` (émulateur Android). |
| `SUPABASE_PUBLISHABLE_KEY` | oui pour le mode en ligne | Clé **publishable** (`sb_publishable_…`) ou ancienne clé `anon`. |

```sh
cp env/example.json env/dev.json      # puis compléter
flutter run --dart-define-from-file=env/dev.json
```

Variable facultative : `MAP_STYLE_URL` (style MapLibre). Par défaut `https://tiles.openfreemap.org/styles/liberty` (gratuit, sans clé). Pour un autre fournisseur : `--dart-define=MAP_STYLE_URL=https://…/style.json`. Ne mettez jamais de clé secrète dans cette URL : elle est publique.

La purge des positions GPS et des coordonnées des alertes SOS (72 h) est planifiée par **pg_cron** (`rider-purge-ride-positions` et `rider-purge-sos-locations`, toutes les heures) quand l'extension est disponible ; la migration l'active automatiquement sur Supabase.

Sans ces valeurs, l'application démarre en mode **« Serveur non configuré »** et l'affiche clairement (accueil et Paramètres). Elle ne simule aucune connexion.

> ⚠️ Ne fournissez **jamais** la clé `service_role` / `sb_secret_…` à l'application : elle contourne toutes les règles RLS. L'application la détecte et refuse de s'initialiser avec. Toute valeur compilée dans une application mobile doit être considérée comme publique.

## 3 bis. Projet de développement existant : `rider-group-dev`

| Élément | Valeur |
| --- | --- |
| Organisation Supabase | RIDER GROUP (offre gratuite) |
| Projet | `rider-group-dev`, référence `zhauuxxtkgkzlkvxtkox`, région eu-west-3 (Paris) |
| URL | `https://zhauuxxtkgkzlkvxtkox.supabase.co` |
| Clé publishable | Supabase → *Project Settings → API Keys* (publique par conception, gardée hors du dépôt) |
| Migrations appliquées | 0001 à 0007, avec des numéros de version alignés sur `supabase/migrations/` |

**Vérifications faites sur ce projet réel :**
- **Security Advisor :** aucune table sans RLS, aucune fonction exposée aux anonymes. Seul reste l'avertissement 0029 « Signed-In Users Can Execute SECURITY DEFINER Function », pour les 26 fonctions de l'API : c'est voulu, car chacune vérifie l'identité et les droits.
- **Performance Advisor :** les index manquants sont corrigés (migration 0007). Les « index inutilisés » s'expliquent par la base encore vide.
- **Scénario de bout en bout** exécuté dans une transaction annulée :
  - création des profils, d'un club et des rôles ;
  - écriture refusée sur `verified_at` ;
  - dépôt de fichier soumis aux politiques RLS ;
  - balade sur approbation, avec le verrouillage respecté ;
  - recherche PostGIS ;
  - suppression d'un compte possédant un fichier Storage (O-09) ;
  - accès anonyme refusé.

  Aucune donnée n'est restée en base.

### APK de test connecté à ce projet

1. Sur GitHub : *Settings → Secrets and variables → Actions → onglet Variables → New repository variable*, créer :
   - `DEV_SUPABASE_URL` = `https://zhauuxxtkgkzlkvxtkox.supabase.co`
   - `DEV_SUPABASE_PUBLISHABLE_KEY` = la clé `sb_publishable_…` du projet
2. À chaque push, ou via *Actions → CI → Run workflow*, le job « APK de test connecté (dev) » produit l'artefact **rider-group-dev-apk**, conservé 14 jours.
3. Installer `rider-group-dev.apk` sur le téléphone. L'APK est signé avec la clé de test : il est installable, mais pas publiable sur le Play Store.

Réglages Supabase à faire dans le tableau de bord (aucun outil ne permet de les modifier à distance) :
- *Authentication → URL Configuration → Redirect URLs* : ajouter `com.ridergroup.ridergroup://auth-callback`.
- *Authentication → Providers → Email* : le service d'e-mails intégré envoie très peu de messages par heure. Pour des essais à plusieurs, configurer un SMTP (*Authentication → SMTP*), ou désactiver temporairement « Confirm email » **sur ce projet de développement uniquement**.

## 3. Projet Supabase (action humaine requise)

Recommandation : **un projet Supabase par environnement** (au minimum `dev` et `prod`) afin de séparer les données.

1. Créer le projet sur <https://supabase.com/dashboard> (région la plus proche des utilisateurs ; à arbitrer selon la latence mesurée depuis la RDC).
2. *Project Settings → API Keys* : copier l'URL du projet et la clé **publishable** dans `env/dev.json`.
3. Lier le dépôt et appliquer les migrations :
   ```sh
   supabase login
   supabase init          # crée supabase/config.toml, conserve supabase/migrations
   supabase link --project-ref <project-ref>
   supabase db push
   ```
4. *Authentication → Providers → Email* : laisser **Confirm email** activé. L'application gère le cas « confirmation requise » : elle affiche un message, puis l'utilisateur se connecte après avoir cliqué le lien.
5. *Authentication → SMTP* : configurer un fournisseur d'e-mails. L'envoi intégré de Supabase est très limité et réservé aux tests.
6. *Authentication → URL Configuration* : ajouter **`com.ridergroup.ridergroup://auth-callback`** dans *Redirect URLs*. Sans cela, les liens de confirmation et de réinitialisation ne rouvriront pas l'application.
   - *Site URL* sert uniquement de page de repli, par exemple pour un lien ouvert sur un ordinateur.
   - Le schéma suit l'identifiant de l'application : s'il change (O-01), mettre à jour `AppConfig.authRedirectScheme`, `AndroidManifest.xml` et `Info.plist`.
7. Désigner un administrateur Rider Group, qui pourra examiner les demandes de badge « Vérifié ». Dans *SQL Editor*, avec l'identifiant visible dans *Authentication → Users* :
   ```sql
   insert into private.platform_admins (user_id, note)
   values ('<uuid-de-l-utilisateur>', 'Administrateur Rider Group');
   ```
   En attendant le tableau de bord (Mission 10), une demande s'examine ainsi :
   ```sql
   -- Lister les demandes en attente
   select r.id, c.name, r.message, r.created_at
     from public.club_verification_requests r join public.clubs c on c.id = r.club_id
    where r.status = 'pending';
   ```
   L'approbation passe par la fonction `public.review_club_verification(request_id, true, 'note')`. Elle doit être appelée par un utilisateur listé dans `platform_admins`, depuis l'application d'administration à venir, ou en SQL après `set request.jwt.claims`. Elle met à jour le badge et journalise la décision.
8. Les buckets Storage `avatars` et `club-media` sont créés par la migration 0004, avec leurs limites et politiques. Rien à configurer à la main.
9. Après `supabase db push`, tester une suppression de compte sur un compte de test (voir O-09 dans `DECISIONS.md`).

### Instance locale (optionnel)

```sh
supabase start                       # nécessite Docker
supabase status                      # affiche l'URL et la clé publishable locales
```
Sur émulateur Android, utiliser `http://10.0.2.2:54321` comme `SUPABASE_URL`.

## 4. Vérifier les migrations et les règles d'accès sans Supabase

Le script commence par recréer, sur une base PostgreSQL + PostGIS **vierge**, ce que fournit Supabase :
- les rôles `anon`, `authenticated` et `service_role` ;
- `auth.users` et `auth.uid()` ;
- les privilèges par défaut.

Il applique ensuite les migrations, puis exécute `supabase/sql_tests/*.sql`. Ces tests jouent des scénarios multi-utilisateurs, chacun agissant « en tant que » un compte, comme PostgREST avec un JWT. Le script s'arrête au premier échec.

```sh
docker run -d --name rider-pg -e POSTGRES_PASSWORD=postgres -p 5432:5432 postgis/postgis:16-3.4
# L'image installe PostGIS dans « public » de la base par défaut : utiliser une base vierge.
psql postgresql://postgres:postgres@localhost:5432/postgres -c 'create database rider template template1'
DATABASE_URL=postgresql://postgres:postgres@localhost:5432/rider scripts/check_migrations.sh
```

La CI exécute ce même script à chaque push.

## 5. Services à configurer lors des missions suivantes

| Service | Mission | Action humaine |
| --- | --- | --- |
| Fournisseur de cartographie | 05 | Choisir après comparaison (tarifs, licence, hors ligne) — voir `docs/DECISIONS.md`. Créer les clés restreintes par application. |
| Firebase Cloud Messaging | 06 | Créer le projet Firebase, ajouter `google-services.json` (ignoré par Git). |
| Apple Push Notification service | 06 | Compte Apple Developer, clé APNs `.p8`, capacités *Push* et *Background Modes*. |
| Signature Android | 11 | Générer le keystore de release, `android/key.properties` (ignoré par Git). |
| Signature iOS | 11 | Certificats et profils via Xcode / App Store Connect. |

## 6. Remarques de sécurité Android

- `android:allowBackup="false"` : empêche la sauvegarde automatique (Google Drive) des données locales, dont les futurs jetons de session.
- La permission `INTERNET` est déclarée dans le manifeste principal (elle n'existe par défaut qu'en debug).

## Tableau de bord web de l'équipe (Mission 11)

Site statique dans `admin_web/`, publié par le workflow « Tableau de bord web »
(`.github/workflows/admin-web.yml`) sur GitHub Pages.

1. GitHub → *Settings → Pages* → *Build and deployment* → Source : **GitHub Actions**.
2. GitHub → *Settings → Environments → github-pages* → *Deployment branches* :
   ajouter la branche de travail (ou `main` une fois fusionnée).
3. Le workflow écrit `config.js` à partir des variables `DEV_SUPABASE_URL` et
   `DEV_SUPABASE_PUBLISHABLE_KEY` (déjà utilisées par l'APK) : aucune clé secrète.
4. Se connecter avec l'e-mail et le mot de passe d'un compte listé dans
   `private.platform_admins` (voir plus haut). Un autre compte est refusé.

Essai local : copier `admin_web/config.example.js` en `admin_web/config.js`
(ignoré par git), puis servir le dossier (`python3 -m http.server`).

## Photos sur Cloudflare R2 (D-81)

- **Bucket R2** : `rider-group-media` (compte Cloudflare du propriétaire).
- **Worker** : `rider-media`, `https://rider-media.ridergroup.workers.dev` ; code dans `workers/rider-media/`, tests `node --test workers/rider-media/test/index.test.js`.
- **Déploiement** : workflow « Worker photos (Cloudflare R2) », à chaque modification du Worker ou à la demande (Actions → Run workflow).
  - Secret GitHub : `CLOUDFLARE_API_TOKEN` (jeton `rider-group-github` : Workers Scripts et Workers R2 Storage en modification, limité au compte).
  - Variables GitHub : `CLOUDFLARE_ACCOUNT_ID`, `DEV_SUPABASE_URL`, `DEV_SUPABASE_PUBLISHABLE_KEY`.
- **Aucun secret dans le Worker** : il transmet le jeton de session aux fonctions SQL `media_*`, qui vérifient les droits.
- **Compilation de l'app** : `scripts/media_url.sh` vérifie que le Worker répond (`/health` → `{"ok":true}`) et passe son adresse en `MEDIA_BASE_URL` ; sinon l'app reste sur Supabase Storage.
- **Renouveler le jeton Cloudflare** : Cloudflare → Profil → Jetons API → `rider-group-github` → Renouveler, puis mettre à jour le secret GitHub.
- **Lancement** : après `scripts/purge_test_data.sql`, vider aussi le bucket R2 (Cloudflare → R2 → `rider-group-media` → supprimer les objets) en plus des buckets Supabase.

## Adresse de contact (D-82)

L'adresse affichée dans l'app (Paramètres → Contact) et sur les pages publiques
(confidentialité, conditions, suppression de compte, guide) vient de la
variable GitHub **`CONTACT_EMAIL`** (*Settings → Secrets and variables → Actions
→ Variables*). Ne jamais y mettre une adresse personnelle.

1. Acheter le domaine (conseillé : Cloudflare Registrar, au prix coûtant).
2. Cloudflare → le domaine → **Email → Email Routing** → activer, puis créer
   `contact@<domaine>` → *Send to* : la boîte personnelle du propriétaire
   (confirmer le lien reçu). Les messages arrivent dans cette boîte ; l'adresse
   personnelle n'est jamais visible.
3. GitHub → variable `CONTACT_EMAIL` = `contact@<domaine>`.
4. Relancer « Tableau de bord web » (pages + PWA) et l'APK / la publication.

Sans variable : la ligne « Contact » est masquée et les pages affichent un texte
neutre. Pour **répondre** depuis `contact@<domaine>` : Gmail → *Paramètres →
Comptes → Envoyer des e-mails en tant que*, avec le SMTP du fournisseur
d'e-mails (ex. Brevo, déjà prévu pour les e-mails d'inscription).

## Notifications de la version web (D-80)

Une seule fois, dans la console Firebase (même projet que l'app Android) :

1. *Paramètres du projet → Général → Vos applications → Ajouter une application
   → Web (`</>`)*, nom « Rider Group Web », sans Firebase Hosting. Noter
   `apiKey` et `appId` affichés.
2. *Paramètres du projet → Cloud Messaging → Configuration Web → Certificats Web
   Push → Générer une paire de clés*. Copier la **clé** (longue, commence souvent
   par `B`).
3. GitHub → *Variables* : `FIREBASE_WEB_API_KEY` (apiKey), `FIREBASE_WEB_APP_ID`
   (appId), `FIREBASE_WEB_VAPID_KEY` (clé de l'étape 2). Ce sont des valeurs
   publiques (pas des secrets).
4. Actions → **« Tableau de bord web »** → *Run workflow*. Le message « Variables
   FIREBASE_WEB_* absentes » ne doit plus apparaître.
5. Sur le téléphone : ouvrir la version web (sur iPhone, depuis l'icône ajoutée
   à l'écran d'accueil) → Profil → Paramètres → Notifications sur ce navigateur
   → Activer.

## Nom de domaine (D-83)

Le site (pages publiques, tableau de bord de l'équipe, version web `/app/`)
passe de `pixel-blackcode.github.io/Raider_APP` au domaine de Rider Group.

1. **Acheter** le domaine : Cloudflare → *Domain Registration → Register
   Domains* (prix coûtant, renouvellement automatique conseillé).
2. **Protéger** le domaine sur GitHub : *photo de profil → Settings → Pages →
   Add a domain* → ajouter l'enregistrement **TXT** indiqué dans Cloudflare
   (*DNS → Records*), puis *Verify*.
3. **DNS Cloudflare** (*DNS → Records*), proxy **désactivé** (nuage gris) :
   - 4 enregistrements **A** pour `@` : `185.199.108.153`, `185.199.109.153`,
     `185.199.110.153`, `185.199.111.153` ;
   - **CNAME** `www` → `pixel-blackcode.github.io`.
4. **GitHub** → dépôt → *Settings → Pages → Custom domain* : saisir le domaine →
   *Save* ; quand le certificat est prêt, cocher **Enforce HTTPS**.
5. **Variable GitHub** `SITE_DOMAIN` = le domaine (sans `https://`), puis
   relancer « Tableau de bord web » : la version web est alors à
   `https://<domaine>/app/`.
6. **Supabase** → *Authentication → URL Configuration → Redirect URLs* :
   ajouter `https://<domaine>/app/**` (liens de confirmation et de mot de passe
   depuis la version web).
7. **Notifications web** : secret Supabase `APP_WEB_URL` =
   `https://<domaine>/app/` (fonction `send-push`). Chaque navigateur doit
   réactiver les notifications une fois (nouvelle adresse).

L'ancienne adresse GitHub Pages redirige automatiquement vers le domaine.

## Liens partagés (D-84)

1. **Fonction SQL** `public.share_preview` (migration `20261218000000_share_previews.sql`).
2. **Worker `rider-share`** : déployé par le workflow « Worker liens partagés »
   (mêmes secret et variables que le Worker photos). Il lit les photos du bucket
   R2 `rider-group-media`.
3. **Domaine, une seule fois** : Cloudflare → Workers & Pages → `rider-share` →
   Settings → Domains & Routes → Add → Custom domain → `go.ridergroup.app`.
   Vérification : `https://go.ridergroup.app/health` répond `{"ok":true}`.
4. **Android** : l'empreinte SHA-256 du certificat de signature est dans
   `workers/rider-share/wrangler.toml` (`ANDROID_CERT_SHA256`). Le jour de la
   publication sur Google Play, ajouter (séparée par une virgule) l'empreinte
   « App signing key » de la Play Console, sinon les liens s'ouvriront dans le
   navigateur au lieu de l'application.
5. Adresse des liens changeable sans code : `--dart-define=SHARE_URL=https://...`.

