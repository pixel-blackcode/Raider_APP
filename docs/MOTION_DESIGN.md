# Rider Group — Bible du motion design

Ce document rassemble tout ce qu'il faut pour créer les vidéos animées de Rider Group :
présentation de l'application, capsules par fonctionnalité, tutoriels « comment
l'utiliser » et publicités. Il peut être :

- **donné tel quel à un motion designer** (ou à une agence) comme brief ;
- **utilisé par vous** dans un outil (After Effects, Canva, CapCut, Jitter, Rive…) ;
- **copié par morceaux dans un outil d'IA** (génération de script, de voix, de storyboard) :
  chaque fiche est autonome.

> Règle d'or : on montre la **vraie application**, de **vrais motards de RDC**, et
> toujours la **sécurité** (casque, équipement, prudence). Jamais de vitesse, de
> rodéo ou de classement de vitesse : ce n'est pas l'esprit de Rider Group.

---

## 1. L'identité en bref

| Élément | Valeur |
|---|---|
| Nom | **Rider Group** (deux mots, R et G majuscules) |
| Signature éditeur | **by OpenSphere** (petit, en fin de vidéo, sous le logo) |
| Promesse | Rouler ensemble, rentrer en sécurité. |
| Pays / public | Motards de toute la **RDC** (Kinshasa, Lubumbashi, Goma, Bukavu, Kisangani, Matadi…), passionnés, clubs, moto-taxis respectueux de la route, vendeurs d'équipement |
| Langue | Français (versions Lingala / Swahili possibles, voir § 9) |
| Ton | Fraternel, fier, rassurant, direct. On tutoie la route, on vouvoie le motard. |
| Prix | **Gratuit** — aucune fonction payante dans l'application |

### Slogans (à choisir selon la vidéo)

- « Rouler ensemble. Rentrer en sécurité. » *(principal)*
- « Ta route. Ton club. Ta sécurité. »
- « La communauté moto de la RDC, dans ta poche. »
- « Pars en groupe, arrive en groupe. »
- « Un SOS, et tout le convoi le sait. »
- « Tu rentres seul ? Tes proches veillent. » *(mode solo)*

### Couleurs (codes exacts de l'application)

| Rôle | Nom | Hex | Usage en motion |
|---|---|---|---|
| Principale | Orange phare | `#E8590C` | Logo, boutons, tracé de la route, accents |
| Secondaire | Or vif | `#FCA311` | Dégradé avec l'orange, badges, étincelles |
| Fond fort | Marine | `#14213D` | Arrière-plans, cartes vedettes, titres |
| Fond sombre | Marine profond | `#0B1224` | Fond de nuit, ouvertures, fins |
| Fond clair | Brume | `#F3F4F7` | Écrans clairs, respirations |
| Texte sombre | Asphalte | `#1C1B1F` | Texte sur fond clair |
| Alerte | Rouge SOS | `#C62828` (sombre : `#FF5449`) | **Uniquement** pour le SOS |
| Succès | Vert | `#2E7D32` (sombre : `#66BB6A`) | « Je suis arrivé », position à jour |

Dégradé signature : **orange `#E8590C` → or `#FCA311`**, à 135°.
Proportions conseillées : 60 % marine / brume, 30 % blanc, 10 % orange.

### Typographies

| Usage | Police | Graisse |
|---|---|---|
| Titres, chiffres, slogans | **Barlow Condensed** (fournie : `assets/fonts/`, licence OFL libre) | 700 – 800, majuscules possibles, interlettrage +2 % |
| Textes, sous-titres | Roboto (Android) / SF Pro (iPhone) ou Inter | 400 – 600 |

Sous-titres : Inter / Roboto 600, blanc sur bandeau marine à 80 %, 2 lignes maximum.

### Logo et éléments graphiques

| Fichier | Contenu |
|---|---|
| `assets/brand/logo_mark.png` | Logo complet |
| `assets/brand/logo_icon.png` | Icône seule |
| `store/icon-1024.png`, `store/icon-512.png` | Icône d'application (stores) |
| `store/feature-graphic.png` | Bannière Google Play (1024 × 500) |
| `web/icons/` | Icônes de la version web |

Style de l'interface à respecter dans les animations :
cartes blanches **très arrondies (rayon 20)**, boutons **pilules**, ombres douces,
icônes Material arrondies, pastilles « Club », « Balade », « Groupe », badge bleu « Vérifié ».

Images et vidéos réelles : routes de RDC (boulevard du 30 Juin, route de Matadi,
Lubumbashi–Likasi, collines du Kivu), groupes en convoi, **casques et équipements
portés**, lumière de fin de journée. Visages souriants, mixité.

---

## 2. Principes d'animation

| Principe | Règle |
|---|---|
| Rythme | Une idée par plan. Plans de 1,5 à 3 s. |
| Entrées | Glissement de 24–40 px + fondu, 300–450 ms |
| Sorties | Plus rapides que les entrées : 200–250 ms |
| Courbes | Entrée : *ease-out* (cubic-bezier 0.2, 0.8, 0.2, 1). Mouvements d'écran : ressort doux (léger rebond, jamais élastique) |
| Écrans du téléphone | Toujours dans une maquette de téléphone, légère inclinaison 3D (≤ 12°), zoom sur la zone utile |
| Tapotements | Cercle blanc à 30 % qui s'agrandit sous le doigt (le « tap » doit se voir) |
| Texte | Mot par mot ou ligne par ligne, jamais lettre par lettre (lisibilité) |
| Transitions | Balayage orange en diagonale, ou tracé de route qui traverse l'écran |
| Accessibilité | Pas de clignotements rapides (> 3 par seconde), contrastes forts, sous-titres toujours présents |

### Motifs signature (à réutiliser dans toutes les vidéos)

1. **Le tracé de route** : une ligne orange qui se dessine sur une carte sombre, du départ
   à l'arrivée (rappelle l'itinéraire et le convoi).
2. **Les points du convoi** : petites pastilles qui avancent ensemble ; le chef devant,
   le serre-file derrière ; un point qui ralentit devient gris (retardataire).
3. **Le phare** : un faisceau lumineux qui balaie l'écran et révèle le logo (ouverture / fin).
4. **L'onde SOS** : cercles rouges concentriques qui partent d'un point puis atteignent
   les autres motards (seule utilisation du rouge).
5. **La coche verte** « Je suis arrivé » : rebond doux + petit son clair.

### Son

- Musique : afro-pop / amapiano / rumba moderne instrumentale, 100–118 BPM, **libre de droits**
  (bibliothèques YouTube Audio Library, Artlist, Epidemic Sound…).
- Bruitages : démarrage de moto (court, propre), clic d'interface, « ding » de notification,
  whoosh léger pour les transitions. Le son SOS doit être distinct mais pas angoissant.
- Mixage : voix au premier plan, musique à −18 dB sous la voix.
- Prévoir une version **sans voix** (lisible uniquement avec les sous-titres) : beaucoup de
  vidéos sont regardées sans le son.

---

## 3. Formats et réglages techniques

| Diffusion | Format | Résolution | Durée |
|---|---|---|---|
| TikTok, Reels, Shorts, statut WhatsApp | 9:16 | 1080 × 1920 | 6 s – 60 s |
| Fil Facebook / Instagram | 4:5 ou 1:1 | 1080 × 1350 / 1080 × 1080 | 15 – 30 s |
| YouTube, présentation, site, salon | 16:9 | 1920 × 1080 (ou 3840 × 2160) | 60 – 120 s |
| Google Play (vidéo promo) | 16:9, lien YouTube public ou non répertorié, sans publicité | 1920 × 1080 | 30 s – 2 min |
| App Store (aperçu d'app) | Portrait, captures **réelles** de l'application uniquement | 886 × 1920 (iPhone 6,5" – 6,9") | 15 – 30 s |

- 30 images/s (60 pour les vidéos d'interface très fluides). Export H.264, MP4, 10–16 Mb/s.
- **Zones de sécurité 9:16** : rien d'important dans les 250 px du haut et les 400 px du bas
  (boutons et légendes des réseaux sociaux).
- Toujours exporter un fichier de **sous-titres .srt** et une version sous-titres incrustés.
- Les vidéos diffusées en RDC doivent rester **légères** (connexions mobiles) : prévoir aussi
  un export 720p de moins de 8 Mo pour WhatsApp.

---

## 4. Catalogue des fonctionnalités (fiches prêtes à animer)

Chaque fiche : **promesse** (une phrase), **écran à filmer**, **gestes à montrer**,
**texte à l'écran**, **durée conseillée**.

### 4.1 Compte et ville
- **Promesse** : « Créez votre compte en une minute, choisissez votre ville. »
- **Écrans** : inscription (case « J'ai 16 ans ou plus »), choix de la ville (liste des villes de la RDC ; une commune comme « Limete » est rattachée à Kinshasa).
- **Texte** : « Gratuit. Votre ville, vos balades. »
- **Durée** : 10 s

### 4.2 Accueil
- **Promesse** : « Tout ce qui se passe près de chez vous, au premier coup d'œil. »
- **Écrans** : accès rapides (Mode solo, Garage, Marketplace), balades à venir, événements, fil.
- **Durée** : 8 s

### 4.3 Balades
- **Promesse** : « Organisez ou rejoignez une balade en quelques gestes. »
- **Gestes** : « Créer une balade » → titre, date, départ, arrivée sur la carte, niveau, places → Publier. Côté participant : « Rejoindre ».
- **Détails à montrer** : filtre « Ma ville / Toute la RDC », balade de club, mention « Expirée » si non démarrée à la date prévue.
- **Texte** : « Départ. Arrivée. C'est parti. »
- **Durée** : 15–20 s

### 4.4 Convoi en direct
- **Promesse** : « Voyez tout votre groupe sur la carte. »
- **Écrans** : carte avec les motards, chef de convoi, serre-file, retardataire repéré.
- **Animation** : motif « points du convoi ».
- **Texte** : « Personne ne reste derrière. »
- **Durée** : 12 s

### 4.5 SOS
- **Promesse** : « Un geste, et tout le convoi est prévenu. »
- **Gestes** : bouton SOS → choix du type → envoi → les autres reçoivent l'alerte (même application fermée) avec la position et la moto → « J'arrive » / accusés de réception.
- **Animation** : onde rouge.
- **Mention obligatoire** : « En cas d'urgence vitale, appelez aussi les secours. » (le numéro d'urgence est réglable dans l'application).
- **Durée** : 15 s

### 4.6 Mode solo
- **Promesse** : « Vous rentrez seul ? Vos proches veillent sur vous. »
- **Gestes** : choisir 1 ou 2 proches (ils acceptent) → « Je pars » avec heure d'arrivée → position facultative → « Je suis arrivé » (coche verte). Sans nouvelles à l'heure prévue : les proches sont prévenus et peuvent demander des nouvelles.
- **Texte** : « Pars tranquille. Arrive serein. »
- **Durée** : 20 s

### 4.7 Clubs et regroupements
- **Promesse** : « Votre club, vos règles, votre famille de route. »
- **Écrans** : boutons « Club » / « Regroupement », page du club (couverture, logo, badge « Vérifié »), rôles, discussion du club (pastille « Club »), publier dans le club, inviter.
- **Détail** : propriétaire et administrateurs peuvent retirer ou bannir ; création réservée aux motards vérifiés.
- **Durée** : 20 s

### 4.8 Vérification
- **Promesse** : « Le badge Vérifié, gage de confiance. »
- **Écrans** : demande de vérification, badge bleu sur le profil et le club.
- **Texte** : « Fini les faux comptes et les clubs usurpés. »
- **Durée** : 10 s

### 4.9 Événements moto
- **Promesse** : « Les grands rassemblements, organisés par des clubs vérifiés. »
- **Écrans** : liste des événements, fiche (lieu sur la carte, dates, co-organisateurs), « J'y vais ».
- **Durée** : 12 s

### 4.10 Fil et communauté
- **Promesse** : « Partagez vos sorties avec ceux qui comprennent. »
- **Écrans** : publication avec jusqu'à 10 photos, réactions, commentaires, publication officielle Rider Group.
- **Durée** : 10 s

### 4.11 Messagerie
- **Promesse** : « Discutez en privé, en groupe, en balade ou en club. »
- **Écrans** : liste des conversations (photo du motard, pastilles Balade / Groupe / Club), envoi d'une photo avec légende.
- **Durée** : 10 s

### 4.12 Marketplace et boutiques
- **Promesse** : « Achetez et vendez entre motards, en confiance. »
- **Écrans** : annonces, filtres, favoris, contact du vendeur, boutiques.
- **Message de confiance** : vendeur vérifié mis en avant ; avertissement « Vendeur non vérifié » et conseils anti-arnaque ; vente de motos réservée aux vérifiés.
- **Durée** : 15 s

### 4.13 Garage
- **Promesse** : « Votre moto, toujours entretenue. »
- **Écrans** : fiche moto (photo), carnet d'entretien, rappels (vidange, pneus, assurance) qui arrivent en notification.
- **Durée** : 12 s

### 4.14 Badges et défis
- **Promesse** : « Chaque route compte. »
- **Écrans** : badges (Première balade, Escapade 100 km, Grand voyageur 500 km, Traversée 1 000 km type Kinshasa–Lubumbashi, Rentré sain, Ange gardien…), défis du mois, « Meilleure balade du mois ».
- **Rappel** : jamais de classement de vitesse.
- **Durée** : 12 s

### 4.15 Notifications, version web, confidentialité
- **Notifications** : demandes, invitations, SOS, rappels — même application fermée.
- **Version web (PWA)** : Rider Group aussi dans le navigateur, installable sur l'écran d'accueil.
- **Confidentialité** : choisir qui voit sa photo (Tous / Mes clubs / Personne), bloquer, signaler, supprimer son compte.

---

## 5. Modèle A — Vidéo de présentation (60–90 s, 16:9 et 9:16)

| Temps | Image | Voix off | Texte à l'écran |
|---|---|---|---|
| 0–4 s | Nuit marine, faisceau de phare qui révèle le logo | *(son de moto qui démarre)* | RIDER GROUP |
| 4–10 s | Vraies images : groupe de motards casqués au départ | « En RDC, la moto, c'est une passion… et une famille. » | |
| 10–18 s | Tracé de route orange sur la carte de la RDC, villes qui s'allument | « Rider Group réunit les motards de tout le pays. » | Kinshasa · Lubumbashi · Goma · Bukavu… |
| 18–28 s | Téléphone : créer puis rejoindre une balade | « Organisez vos balades, rejoignez celles de votre ville. » | Balades |
| 28–36 s | Carte convoi, points qui avancent | « Pendant la route, voyez tout votre groupe. » | Convoi en direct |
| 36–44 s | Bouton SOS, onde rouge | « Un problème ? Un geste, et le convoi est prévenu. » | SOS |
| 44–52 s | Mode solo, coche verte | « Vous rentrez seul ? Vos proches veillent. » | Mode solo |
| 52–62 s | Montage rapide : club, discussion, marketplace, garage, badges | « Clubs, discussions, annonces, entretien, badges… tout est là. » | |
| 62–70 s | Groupe qui arrive au coucher du soleil | « Rouler ensemble. Rentrer en sécurité. » | Rouler ensemble. Rentrer en sécurité. |
| 70–75 s | Logo + boutons stores + « by OpenSphere » | « Rider Group. Gratuit, sur Android, iPhone et le web. » | Disponible sur Google Play · App Store · Web |

---

## 6. Modèle B — Capsule fonctionnalité (15–30 s, 9:16)

Structure à réutiliser pour chaque fiche du § 4 :

1. **Accroche (0–3 s)** — une question ou une situation : « Tu rentres seul ce soir ? »
2. **Solution (3–6 s)** — nom de la fonction + icône : « Mode solo. »
3. **Démonstration (6–20 s)** — 3 gestes maximum dans le téléphone, tapotements visibles.
4. **Bénéfice (20–25 s)** — phrase promesse de la fiche.
5. **Fin (25–30 s)** — logo, « Gratuit », boutons stores, « by OpenSphere ».

Exemples d'accroches :

| Fonction | Accroche |
|---|---|
| SOS | « Panne en pleine route, loin du groupe ? » |
| Convoi | « Qui est encore derrière ? » |
| Mode solo | « Tu rentres seul ce soir ? » |
| Garage | « C'était quand, ta dernière vidange ? » |
| Marketplace | « Un casque d'occasion… mais le vendeur est-il fiable ? » |
| Clubs | « Ton club mérite mieux qu'un groupe WhatsApp. » |
| Badges | « 1 000 km. Kinshasa–Lubumbashi. Ça se fête. » |

---

## 7. Modèle C — Tutoriels « Comment utiliser » (série, 30–60 s chacun)

Format : 9:16 et 16:9, voix calme, **une seule tâche par épisode**, numérotation visible
(« Tuto 3/10 »), le chemin dans l'application écrit à l'écran
(ex. `Profil → Paramètres → Notifications`).

| N° | Titre | Étapes à montrer |
|---|---|---|
| 1 | Créer son compte et choisir sa ville | Inscription → confirmation e-mail → ville |
| 2 | Compléter son profil et sa photo | Profil → Modifier → photo → qui voit ma photo |
| 3 | Rejoindre une balade | Balades → filtre ville → fiche → Rejoindre |
| 4 | Créer une balade | Créer → départ/arrivée sur la carte → publier → inviter |
| 5 | Rouler en convoi | Démarrer la balade → carte du convoi → chef / serre-file |
| 6 | Envoyer et recevoir un SOS | Bouton SOS → type → envoi → répondre « J'arrive » |
| 7 | Activer le mode solo | Choisir ses proches → Je pars → Je suis arrivé |
| 8 | Créer ou rejoindre un club | Clubs → Club / Regroupement → inviter → discussion du club |
| 9 | Gérer son club | Rôles, photo et couverture (📷), retirer / bannir, vérification |
| 10 | Vendre en confiance | Marketplace → nouvelle annonce → photos → règles et anti-arnaque |
| 11 | Garage et rappels | Ajouter sa moto → entretien → rappel |
| 12 | Installer la version web | Navigateur → Installer / Sur l'écran d'accueil → activer les notifications |

Fin de chaque tuto : « Une question ? Le guide complet est dans Profil → Paramètres → Guide. »

---

## 8. Modèle D — Publicités

### 8.1 Bumper 6 s (9:16 et 16:9)
1. 0–2 s : bouton SOS + onde rouge.
2. 2–4 s : « Un geste. Tout le convoi le sait. »
3. 4–6 s : logo + « Gratuit ».

### 8.2 Pub 15 s
| Temps | Image | Texte / voix |
|---|---|---|
| 0–3 s | Groupe de motards casqués qui démarre | « Tu roules en groupe ? » |
| 3–8 s | Téléphone : balade → convoi | « Organise, rejoins, suis ton convoi. » |
| 8–12 s | SOS + mode solo | « Et rentre toujours en sécurité. » |
| 12–15 s | Logo, stores | « Rider Group. Gratuit. » |

### 8.3 Pub 30 s — 3 angles au choix

| Angle | Accroche | Fonctions mises en avant | Fin |
|---|---|---|---|
| **Sécurité** (familles, proches) | « Chaque soir, quelqu'un attend un motard à la maison. » | Mode solo, SOS, convoi | « Rouler ensemble. Rentrer en sécurité. » |
| **Communauté** (clubs, jeunes) | « Ton club. Ta route. Ta famille. » | Clubs, discussion, événements, badges | « Rejoins la communauté moto de la RDC. » |
| **Confiance commerce** (vendeurs) | « Acheter une moto sans se faire arnaquer ? » | Vérification, marketplace, boutiques | « Achète et vends entre motards vérifiés. » |

### 8.4 Appels à l'action
- « Télécharge Rider Group, c'est gratuit. »
- « Disponible sur Google Play, l'App Store et le web. »
- « Rejoins ton club sur Rider Group. »

---

## 9. Voix off et langues

- **Français** : voix chaleureuse, 25–40 ans, accent congolais naturel bienvenu, débit posé
  (environ 150 mots par minute).
- **Lingala** (Kinshasa, Ouest) et **Swahili** (Est : Goma, Bukavu, Lubumbashi) : versions
  courtes très efficaces sur les réseaux. Toujours faire **relire par un locuteur natif** ;
  ne pas se fier à une traduction automatique.
- Garder les noms des fonctions **identiques à l'application** (« Mode solo », « SOS »,
  « Convoi », « Garage ») pour que l'utilisateur les retrouve.

---

## 10. Règles à respecter (sécurité, stores, données)

1. **Sécurité routière** : casque et équipements portés dans toutes les images ; pas de
   vitesse, de roue arrière, de téléphone manipulé en roulant (on touche le téléphone **à l'arrêt**).
2. **Pas de classement de vitesse**, pas de compétition : les badges récompensent la régularité,
   la distance parcourue sur plusieurs sorties et l'entraide.
3. **SOS** : toujours rappeler qu'en cas d'urgence vitale il faut aussi appeler les secours.
4. **Vraie application** : les captures doivent venir de l'application réelle (obligatoire pour
   l'aperçu App Store ; pas de fonctions inventées, pas de prix : tout est gratuit).
5. **Données personnelles** : filmer avec un **compte de démonstration** et des données fictives
   (noms, numéros, plaques, adresses). Aucun vrai numéro de téléphone ni vraie adresse à l'écran.
   Flouter les plaques et les visages des personnes qui n'ont pas donné leur accord.
6. **Droits** : musique et images libres de droits ou achetées ; accord écrit des motards et
   clubs filmés ; logos de marques de motos évités en gros plan.
7. **Marques des stores** : utiliser les badges officiels « Disponible sur Google Play » et
   « Télécharger dans l'App Store » sans les modifier (téléchargeables sur les sites de Google
   et d'Apple).
8. **Signature** : « by OpenSphere » en fin de vidéo, discret, sous le logo Rider Group.

---

## 11. Préparer les captures d'écran et d'interface

1. Utiliser un **compte de démonstration** rempli de données fictives propres : quelques balades
   à venir, un club vérifié avec logo et couverture, des publications avec photos, une annonce,
   une moto au garage, plusieurs badges.
2. Enregistrer l'écran :
   - Android : enregistreur d'écran intégré (ou `scrcpy --record` depuis un ordinateur) ;
   - iPhone : Centre de contrôle → Enregistrement de l'écran ;
   - Web : la PWA dans le navigateur, fenêtre au format téléphone (outils de développement → mode appareil).
3. Avant d'enregistrer : mode **Ne pas déranger**, batterie pleine, heure propre (ex. 9:41),
   luminosité au maximum, thème **clair** pour la plupart des plans et **sombre** pour les plans
   de nuit / convoi.
4. Filmer chaque geste **lentement**, avec une pause de 1 s avant et après : on accélère au montage.

---

## 12. Prompts prêts à l'emploi (outils d'IA)

**Script**
> Écris le script d'une vidéo de [durée] secondes au format [9:16 / 16:9] pour l'application
> mobile Rider Group (communauté et sécurité des motards en RDC, gratuite). Sujet : [fonction,
> fiche § 4]. Ton fraternel et rassurant, en français. Structure : accroche, démonstration en
> 3 gestes, bénéfice, appel à l'action « Télécharge Rider Group, c'est gratuit ». Pas de vitesse,
> casque toujours porté. Donne un tableau Temps / Image / Voix off / Texte à l'écran.

**Storyboard / visuels**
> Storyboard de [n] plans pour une publicité Rider Group. Palette : marine #14213D, orange
> #E8590C, or #FCA311, fond clair #F3F4F7. Titres en Barlow Condensed gras. Motifs : tracé de
> route orange sur carte sombre, points de convoi, faisceau de phare, onde rouge SOS. Motards
> casqués sur des routes de RDC au coucher du soleil.

**Voix off**
> Voix masculine ou féminine chaleureuse, 30 ans, français avec un léger accent congolais,
> débit posé, ton fier et rassurant.

---

## 13. Liste de contrôle avant diffusion

- [ ] Logo correct, signature « by OpenSphere » en fin
- [ ] Couleurs et polices de la marque respectées
- [ ] Sous-titres présents et sans faute ; version sans son compréhensible
- [ ] Captures issues de la vraie application, compte de démonstration
- [ ] Aucune donnée personnelle réelle visible
- [ ] Casques et équipements, aucune scène de vitesse
- [ ] Mention secours pour toute vidéo SOS
- [ ] Musique et images libres de droits, autorisations des personnes filmées
- [ ] Badges stores officiels ; « Gratuit » exact
- [ ] Formats exportés : 9:16, 1:1 ou 4:5, 16:9 ; version légère pour WhatsApp
