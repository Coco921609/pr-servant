# Préservant

**Préservant** est une application Flutter destinée à accompagner la formation et le suivi des serviteurs au sein de l’Église copte orthodoxe. Elle réunit dans un même espace les cours, les devoirs, les versets et le suivi des présences, avec des accès adaptés au rôle de chaque utilisateur.

## Aperçu de l’application

Les visuels ci-dessous sont des **maquettes illustratives réalisées à partir du code Flutter de `lib/`**. Ils reprennent la palette copte, les composants et les rubriques présentes dans l’application. Ce ne sont pas des captures d’écran réelles.

<p align="center">
  <img src="docs/aperçu/accueil.svg" alt="Aperçu illustratif de l’accueil de Préservant" width="250">
  &nbsp;&nbsp;
  <img src="docs/aperçu/cours.svg" alt="Aperçu illustratif de la page des cours" width="250">
  &nbsp;&nbsp;
  <img src="docs/aperçu/devoirs.svg" alt="Aperçu illustratif de la remise des devoirs" width="250">
</p>

<p align="center"><em>Accueil · Mes cours · Devoirs &amp; travaux</em></p>

## ✦ Le parcours de l’application

<p align="center">
  <strong>17 ÉCRANS ILLUSTRÉS · 1 PAR ÉCRAN · 3 TEMPS DE DÉCOUVERTE</strong><br>
  <em>De l’ouverture de Préservant à la formation des serviteurs, puis à l’encadrement et au suivi.</em>
</p>

### 01 / Entrer dans Préservant

<sub>OUVERTURE · CONNEXION · CRÉATION DU COMPTE</sub>

| **01 — Ouverture** | **02 — Connexion** |
|:---:|:---:|
| <a href="docs/parcours/01-ouverture.svg"><img src="docs/parcours/01-ouverture.svg" alt="01 — Ouverture de Préservant" width="220"></a> | <a href="docs/parcours/02-connexion.svg"><img src="docs/parcours/02-connexion.svg" alt="02 — Connexion" width="220"></a> |
| **03 — Choix du profil** | **04 — Identité** |
| <a href="docs/parcours/03-choix-profil.svg"><img src="docs/parcours/03-choix-profil.svg" alt="03 — Choix du profil" width="220"></a> | <a href="docs/parcours/04-identite.svg"><img src="docs/parcours/04-identite.svg" alt="04 — Informations d’identité" width="220"></a> |
| **05 — Informations personnelles** | **06 — Sécurité du compte** |
| <a href="docs/parcours/05-informations.svg"><img src="docs/parcours/05-informations.svg" alt="05 — Informations personnelles" width="220"></a> | <a href="docs/parcours/06-securite.svg"><img src="docs/parcours/06-securite.svg" alt="06 — Sécurisation du compte" width="220"></a> |

### 02 / Le quotidien du préserviteur

<sub>ACCUEIL · COURS · DEVOIRS · VERSETS · PROFIL</sub>

| **07 — Accueil du préserviteur** | **08 — Mes cours** |
|:---:|:---:|
| <a href="docs/parcours/07-accueil-preseviteur.svg"><img src="docs/parcours/07-accueil-preseviteur.svg" alt="07 — Accueil du préserviteur" width="220"></a> | <a href="docs/parcours/08-mes-cours.svg"><img src="docs/parcours/08-mes-cours.svg" alt="08 — Mes cours" width="220"></a> |
| **09 — Rendre un devoir** | **10 — Versets du mois** |
| <a href="docs/parcours/09-rendre-devoir.svg"><img src="docs/parcours/09-rendre-devoir.svg" alt="09 — Rendre un devoir" width="220"></a> | <a href="docs/parcours/10-versets-mois.svg"><img src="docs/parcours/10-versets-mois.svg" alt="10 — Versets du mois" width="220"></a> |
| **11 — Paramètres et profil** | |
| <a href="docs/parcours/11-parametres-profil.svg"><img src="docs/parcours/11-parametres-profil.svg" alt="11 — Paramètres et profil" width="220"></a> | |

### 03 / Encadrer et suivre les serviteurs

<sub>ESPACE PROFESSEUR · PUBLICATION · CORRECTION · PRÉSENCES</sub>

| **12 — Accueil professeur** | **13 — Publication d’un cours** |
|:---:|:---:|
| <a href="docs/parcours/12-accueil-professeur.svg"><img src="docs/parcours/12-accueil-professeur.svg" alt="12 — Accueil professeur et liste des préserviteurs" width="220"></a> | <a href="docs/parcours/13-publication-cours.svg"><img src="docs/parcours/13-publication-cours.svg" alt="13 — Publication d’un cours" width="220"></a> |
| **14 — Devoirs et rendus** | **15 — Gestion des versets** |
| <a href="docs/parcours/14-devoirs-professeur.svg"><img src="docs/parcours/14-devoirs-professeur.svg" alt="14 — Gestion des devoirs et rendus" width="220"></a> | <a href="docs/parcours/15-gestion-versets.svg"><img src="docs/parcours/15-gestion-versets.svg" alt="15 — Gestion des versets" width="220"></a> |
| **16 — Appel et gestion des absences** | **17 — Bilan des présences** |
| <a href="docs/parcours/16-gestion-absences.svg"><img src="docs/parcours/16-gestion-absences.svg" alt="16 — Appel et gestion des absences" width="220"></a> | <a href="docs/parcours/17-bilan-absences.svg"><img src="docs/parcours/17-bilan-absences.svg" alt="17 — Bilan des présences et absences" width="220"></a> |

<p align="center">
  <sub>Ces visuels sont des maquettes illustratives réalisées à partir des écrans et composants de <code>lib/login.dart</code> et <code>lib/app.dart</code>. Les textes et profils affichés servent d’exemples ; il ne s’agit pas de captures d’écran réelles ni de données issues des comptes.</sub>
</p>

## Présentation

L’application propose une interface aux couleurs inspirées de l’art copte : tons sombres, rouge ocre et détails dorés, motifs d’églises et croix coptes.

Elle s’appuie sur **Supabase** pour l’authentification et la synchronisation des données entre les utilisateurs.

## Fonctionnalités

L’application distingue trois profils : **Préseviteur (serviteur)**, **Professeur** et **Chef d’église**. Chaque profil dispose d’un espace adapté à ses responsabilités.

### 🙋 Préseviteur / Serviteur

- **Consulter les cours** : accéder aux cours publiés pour sa classe (1ère ou 2ème année), avec les notes et les documents joints.
- **Rendre les devoirs** : consulter les devoirs proposés, choisir l’enseignant destinataire et envoyer un fichier en réponse.
- **Consulter les versets** : retrouver les versets partagés dans l’application.
- **Suivre son espace personnel** : consulter les informations de son compte et modifier son profil, ses coordonnées et sa photo.
- **Accéder à ses contenus** : retrouver les cours correspondant à sa classe et naviguer par période.

### 👨‍🏫 Professeur

- **Suivre les serviteurs** : consulter la liste des préservants des deux années et accéder aux informations de leur profil.
- **Publier des cours** : créer des cours avec un titre, des notes, une classe, une période et un fichier joint ; modifier ou supprimer les cours.
- **Donner des devoirs** : préparer et publier des devoirs, joindre des documents et suivre les travaux envoyés par les serviteurs.
- **Corriger les rendus** : consulter les fichiers déposés, modifier le suivi d’un rendu et renseigner une note.
- **Partager des versets** : ajouter des versets avec leur titre, leur référence, leur texte, leur classe et leur période.
- **Gérer les absences** : consulter les présences et absences par date et par classe, ainsi que le bilan annuel.

*Le professeur consulte les profils des serviteurs ; la modification de leur classe est réservée au chef d’église.*

### ⛪ Chef d’église

Le chef d’église dispose des fonctionnalités d’encadrement des professeurs, avec des possibilités supplémentaires de gestion :

- **Vue d’ensemble des serviteurs** : consulter les préservants et filtrer la liste par 1ère ou 2ème année.
- **Gérer les classes** : modifier la classe d’un serviteur lorsque sa situation évolue.
- **Gérer les cours et les devoirs** : accéder aux contenus pédagogiques, aux devoirs et aux rendus.
- **Suivre les résultats** : consulter les travaux remis et les notes renseignées.
- **Gérer les versets** : publier et gérer les versets partagés.
- **Superviser les présences** : consulter les absences du jour et les bilans annuels par classe.
- **Aider à l’accès aux comptes** : réinitialiser le mot de passe d’un serviteur depuis l’espace réservé au chef d’église.

### Fonctionnalités communes

- **Compte personnel** : inscription, connexion et gestion du profil.
- **Données synchronisées** : les informations sont enregistrées dans Supabase et accessibles depuis les appareils connectés.
- **Interface adaptée** : navigation et actions affichées selon le rôle de l’utilisateur.


## Technologies

- [Flutter](https://flutter.dev/) et [Dart](https://dart.dev/)
- [Supabase](https://supabase.com/) : authentification, base de données et stockage
- [Riverpod](https://riverpod.dev/) : gestion d’état
- [intl](https://pub.dev/packages/intl) : gestion des dates et formats
- [image_picker](https://pub.dev/packages/image_picker) et [file_picker](https://pub.dev/packages/file_picker) : sélection de photos et de fichiers

## Lancer le projet

### Prérequis

- Flutter installé et configuré
- Un projet Supabase configuré pour l’application

### Installation

Clonez le dépôt :

```bash
git clone https://github.com/Coco921609/pr-servant.git
cd pr-servant
```

Installez les dépendances :

```bash
flutter pub get
```

Vérifiez la configuration Supabase dans `lib/main.dart` (URL du projet et clé publique/publishable), puis lancez l’application :

```bash
flutter run
```

## Configuration Supabase

L’application utilise notamment les données de profil (`profiles`), les cours (`cours`), les versets (`versets`) et les absences (`absences`), ainsi que le stockage des photos de profil.

Pour un déploiement, configurez les tables, les règles **Row Level Security (RLS)** et les autorisations de stockage dans votre propre projet Supabase. Ne placez jamais de clé `service_role` dans une application cliente.

## Dépôt

[https://github.com/Coco921609/pr-servant](https://github.com/Coco921609/pr-servant)

---

*Préservant — un espace numérique pour accompagner la formation et le suivi des serviteurs.*
