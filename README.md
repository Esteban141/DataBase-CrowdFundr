# CrowdFundr – Base de données pour une plateforme de financement participatif

## Introduction

Ce projet propose la conception d’une base de données pour **CrowdFundr**, une plateforme de financement participatif.  

La base de données permet de gérer le contexte suivant :

- Les projets proposés (technologiques, artistiques, sociaux)
- Les équipes de créateurs et leurs rôles
- Les contributions financières des utilisateurs
- Les contreparties numériques et physiques
- Les évaluations et avis des utilisateurs

Le contenu qui suit **représente la note de clarification** établie par notre groupe.

---

## Répartition du travail
| Phase         | Esteban | Kilian | Maxime | Timothé |
|---------------|---------|--------|--------|---------|
| NdC           |    1    |    1   |    1   |    1    |
| MCD           |    1    |    1   |    1   |    1    |
| MLD           |    0    |    0   |    0   |    0    |
| SQL           |    0    |    0   |    0   |    0    |
| Python        |    0    |    0   |    0   |    0    |
| Normalisation |    0    |    0   |    0   |    0    |

---

## Concepts et entités principales

### Projet
Un projet possède :

- Titre, description, objectif financier et date de lancement
- Optionnellement un incubateur partenaire
- Des attributs spécifiques selon le type :
  - **Technologique** : type d’innovation
  - **Artistique** : médium principal
  - **Social** : région cible et éventuellement un ou plusieurs soutiens d’ONG

### Utilisateur
Un utilisateur (contributeur) possède :

- Pseudo unique, adresse mail, nom, date de naissance
- Peut effectuer plusieurs contributions financières à un même projet
- Peut évaluer un projet (note de 1 à 5) et laisser un avis textuel

### Contribution et Contrepartie
- Une **contribution** est liée à un utilisateur et à un projet, possède une date et un montant, et peut inclure une contrepartie.
- Les **contreparties** peuvent être :
  - **Numériques** : format de fichier et taille en Mo
  - **Physiques** : poids estimé et frais de livraison, expédiées par un transporteur unique

### Équipe et Rôles
- Un projet peut être porté par plusieurs membres d’équipe
- Chaque membre a un **rôle unique** par projet (chef de projet, développeur, designer, community manager)

### Incubateurs et ONG
- Les projets peuvent être accompagnés par un incubateur
- Les projets sociaux peuvent être soutenus par une ou plusieurs ONG

---

## Contraintes métier importantes

Certaines règles métier ne peuvent pas être représentées directement dans le MCD mais sont très importantes pour la logique applicative :

- Un utilisateur **ne peut laisser qu’un seul avis par projet**.  
- Un utilisateur **ne peut évaluer un projet que s’il a déjà contribué financièrement** à ce projet.  
- Un membre d’équipe **ne peut avoir qu’un seul rôle par projet**.  
- Le montant total collecté pour un projet **n’est pas stocké** mais calculé dynamiquement comme la somme des contributions.  
- Les cardinalités minimales ont été définies à 0 lorsque le sujet ne précisait pas de contrainte stricte (ex. pour pays, ONG ou transporteurs), afin de conserver une modélisation neutre et flexible.

---

## Notes techniques

- La base est conçue pour gérer les relations complexes entre projets, contributeurs et contreparties, tout en respectant les contraintes d’unicité et les dépendances métier.  
- Les types de projet sont modélisés avec des classes abstraites et spécialisées (héritage) pour distinguer les attributs propres à chaque type.  
- Les relations entre entités telles que `Contribution ↔ Projet ↔ Contrepartie` ou `Membre ↔ Collaboration ↔ Projet` sont définies pour simplifier le plus possible les requêtes SQL ammenées à manipuler les données de ces tables.

---

## Objectifs fonctionnels

La base permet de répondre aux questions techniques énoncées dans le sujet :

1. **Projets artistiques dépassant leur objectif financier** impliquant des membres spécifiques.
2. **Moyenne des notes des projets sociaux** soutenus par une ONG particulière, filtrée par montant de contribution.
3. **Nombre d’utilisateurs distincts** ayant réclamé au moins une contrepartie physique via un transporteur donné pour des projets accompagnés par un incubateur.

---

Esteban RODRIGUES - Kilian LENTZ - Maxime GAMONDELE - Timothée POUPINEAU

---