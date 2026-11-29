# Préservant

**Préservant** est une application Flutter destinée à accompagner la formation et le suivi des serviteurs au sein de l’Église copte orthodoxe. Elle réunit dans un même espace les cours, les devoirs, les versets et le suivi des présences, avec des accès adaptés au rôle de chaque utilisateur.

## Aperçu de l’application

<p align="center">
  <img src="assets/image/logo.webp" alt="Logo de Préservant" width="220">
</p>

<p align="center"><em>Préservant — une application dédiée à la formation et au suivi des serviteurs.</em></p>

> Les captures des écrans (connexion, accueil, cours et devoirs) seront ajoutées dans cette section dès qu’elles seront disponibles. L’image ci-dessus présente le logo de l’application, pas une capture de son interface.

## Présentation

L’application propose une interface aux couleurs inspirées de l’art copte : tons sombres, rouge ocre et détails dorés, motifs d’églises et croix coptes.

Elle s’appuie sur **Supabase** pour l’authentification et la synchronisation des données entre les utilisateurs.

## Fonctionnalités

- **Comptes et profils** : inscription, connexion, gestion des informations personnelles et de la photo de profil.
- **Gestion par rôles** : espaces et actions adaptés aux préservants, aux professeurs et au chef d’église.
- **Accueil** : consultation des informations et des cours selon le profil connecté.
- **Cours** : publication, modification et suppression des cours, avec titre, notes, classe, période et fichier associé.
- **Rendu des devoirs** : consultation des devoirs et dépôt de fichiers par les préservants ; suivi et gestion des rendus côté encadrants.
- **Versets** : partage et consultation de versets, avec titre, référence, classe et période.
- **Gestion des absences** : suivi des présences par date et par classe, avec bilan annuel pour les rôles autorisés.
- **Paramètres** : modification du profil, des coordonnées et de la photo personnelle.

Les données sont chargées depuis Supabase afin que les utilisateurs autorisés puissent retrouver les informations partagées.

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
