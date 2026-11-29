# Préservant

**Préservant** est une application Flutter destinée à accompagner la formation et le suivi des serviteurs au sein de l’Église copte orthodoxe. Elle réunit dans un même espace les cours, les devoirs, les versets et le suivi des présences, avec des accès adaptés au rôle de chaque utilisateur.

## Aperçu réel de l’application

Les captures ci-dessous sont générées automatiquement depuis les widgets Flutter de l’application, dans un viewport mobile de **430 × 932 px**. Elles montrent les écrans réellement exécutés, et non des maquettes dessinées.

<p align="center">
  <img src="docs/screenshots/01-ouverture.png" alt="Écran d’ouverture réel de Préservant" width="250">
  &nbsp;&nbsp;
  <img src="docs/screenshots/02-connexion.png" alt="Écran réel de connexion et inscription" width="250">
</p>

<p align="center"><em>Ouverture · Connexion et inscription</em></p>

Les autres espaces (préserviteur, professeur et chef d’église) nécessitent une session authentifiée et des données Supabase. Ils ne sont pas remplacés ici par de fausses captures. Le parcours fonctionnel détaillé est décrit plus bas.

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
