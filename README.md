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
| Phase         | Esteban | Kilian | Maxime | Timothée|
|---------------|---------|--------|--------|---------|
| NdC           |    2    |    0   |    0   |    1    |
| MCD           |    1    |    1   |    2   |    1    |
| MLD           |    1    |    1   |    1   |    1    |
| SQL           |    1    |    2   |    2   |    1    |
| Python        |    0    |    1   |    0   |    1    |
| Total         |    5    |    5   |    5   |    5    |

---

## Concepts et entités principales

### Personne

Une personne possède :

- Un nom (clé candidate)
- Une date de naissance

Cette entité abstraite est spécialisée en :

### Utilisateur

Un utilisateur possède :

- Un pseudo (unique et clé candidate)
- Une adresse mail
- Les attributs hérités de Personne

Il peut :

- Effectuer plusieurs contributions financières à des projets
- Évaluer des projets auxquels il a contribué

### Membre

Un membre d'équipe possède :

- Un prénom (clé candidate)
- Un pays
- Les attributs hérités de Personne

Il peut participer à plusieurs projets.

### Projet

Un projet possède :

- Un titre (clé candidate)
- Une description
- Un objectif financier
- Une date de lancement
- Éventuellement un incubateur partenaire

Trois spécialisations sont distinguées :

- Projet technologique
- Projet artistique
- Projet social

Éventuellement une ou plusieurs ONG partenaires

### Contribution

La contribution est modélisée comme une classe d'association entre un utilisateur et un projet.

Elle possède :

- Une date
- Un montant

Une contribution peut être associée à une contrepartie.

Un même utilisateur peut effectuer plusieurs contributions sur un même projet.

### Avis

L'avis est modélisé comme une classe d'association entre un utilisateur et un projet.

Il possède :

- Une note comprise entre 0 et 5
- Une date
- Un commentaire

Chaque couple (Utilisateur, Projet) ne peut posséder qu'un seul avis.

### Collaboration

La collaboration est modélisée comme une classe d'association entre un membre et un projet.

Elle possède :

- Un rôle

Chaque membre ne peut avoir qu'un seul rôle pour un projet donné.

### Contreparties

Une contrepartie ne possède aucun attribut dans le MCD.

Deux spécialisations existent :

- Contrepartie numérique
- Contrepartie physique

Chaque contrepartie physique est expédiée par un expéditeur unique.

### Expéditeur

Un expéditeur possède :

- Un nom (clé candidate)
- Un délai moyen de livraison

### ONG

Une ONG possède :

- Un numéro d'enregistrement unique
- Un nom
- Un pays

Les ONG peuvent soutenir plusieurs projets sociaux.

### Incubateur

Un incubateur possède :

- Un nom (clé candidate)
- Une année de création
- Un budget d'accompagnement

Un incubateur peut accompagner plusieurs projets.

## Contraintes métier importantes

Les contraintes suivantes doivent être respectées :

- Un utilisateur peut effectuer **plusieurs contributions** sur un même projet.
- Un utilisateur ne peut laisser qu'un seul avis par projet.
- Un membre d'équipe ne peut avoir qu'un seul rôle par projet.
- Le montant total collecté pour un projet n'est pas stocké ; il est calculé comme la somme des contributions associées.
- Un projet peut être accompagné par au plus un incubateur.
- Une contribution peut être associée à au plus une contrepartie.

### Contrainte d'inclusion entre Avis et Contribution

Un utilisateur ne peut évaluer un projet que s'il a déjà contribué à ce projet.

Cette règle est exprimable dans le modèle relationnel par une contrainte d'inclusion :

```
idUtilisateur,idProjet (Avis) ⊆ idUtilisateur,idProjet(Contribution)
```

Cette contrainte garantit que tout couple (Utilisateur, Projet) présent dans la relation Avis est également présent dans la relation Contribution.

## Notes techniques

**Changement des clés entre MCD et MLD :** Toutes les clés candidates à l'exception du numéro d'enregistrement sur la table des ONG, ont été remplacées par des clés artificielles lors du passage du MCD au MLD. 

Les spécialisations Personne, Projet et Contrepartie sont modélisées par héritage.

Les associations porteuses d'attributs (Contribution, Avis, Collaboration) sont modélisées sous forme de classes d'association.

Les notions de région, pays, format de fichier et rôle sont représentées par des attributs simples car elles ne possèdent pas suffisamment de propriétés propres pour justifier une entité indépendante dans le MCD.

Les identifiants techniques ont été ajoutés aux entités principales afin de faciliter leur transformation vers le modèle relationnel.

La contrainte d'évaluation conditionnée à une contribution préalable pourra être traduite dans le modèle relationnel à l'aide d'une contrainte d'inclusion ou d'une clé étrangère adaptée selon la transformation retenue.

## Traitement des commentaires de M. ABDELMALEK

NDC - Discuter les choix de transformation de l'héritage en relationnel : OK\n
MCD - Transformer les classes Format, Region, Role et Pays en simples attributs : OK\n
MCD - Modéliser Avis, Contribution et Collaboration comme des classes d'association : OK\n
MCD - Créer une classe mère abstraite (ex: Personne) pour Membre et Utilisateur : OK\n
MCD - Ajouter les identifiants manquants ({key}) sur les classes concernées : OK\n
MCD - Ajouter une contrainte d'inclusion pour l'obligation de contribuer avant d'évaluer : OK\n
MCD - Supprimer toutes les clés artificielles : en cours

---

**Maxime GAMONDELE - Kilian LENTZ - Timothée POUPINEAU - Esteban RODRIGUES**

---