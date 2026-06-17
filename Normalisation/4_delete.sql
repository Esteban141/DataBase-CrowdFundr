-- ============================================================================
-- 1. DELETE ALL SUR CHACUNE DE NOS TABLES
-- ============================================================================

-- On commence par vider la table mère des personnes physiques
-- Par cascade automatique, cela va vider : Utilisateur, Membre, Contribution, 
-- Contrepartie, Contrepartie_numerique, Contrepartie_physique, Avis et Collaboration.
DELETE FROM Personne;

-- On vide la table des projets
-- Par cascade automatique, cela va vider : Projet_Tech, Projet_Art, Projet_Social, Soutient
DELETE FROM Projet;

-- On vide les autres tables indépendantes
DELETE FROM ONG;
DELETE FROM Incubateur;
DELETE FROM Expediteur;


-- ============================================================================
-- 2. DELETE WHERE ID = 101 (Utilisateur / Avis / Projet / Contribution / etc.)
-- ============================================================================

-- Note : L'utilisateur 101 est une Personne. Grâce au ON DELETE CASCADE défini 
-- dans l'architecture, si l'on souhaite supprimer définitivement l'utilisateur 101 
-- ainsi que toutes ses données liées (Avis, Contributions, Contreparties), 
-- il suffit d'exécuter la TOUTE DERNIÈRE requête de ce script (DELETE FROM Personne).
-- Cependant, voici les requêtes si tu souhaites faire des suppressions chirurgicales :

-- Suppression des collaborations de l'id 101 
-- (Metier : s'il s'agit de l'id_personne 101 dans Membre)
DELETE FROM Collaboration 
WHERE id_personne = 101;

-- Suppression uniquement des avis de la personne 101
DELETE FROM Avis 
WHERE id_personne = 101;

-- Suppression uniquement des contreparties numériques de l'utilisateur 101
DELETE FROM Contrepartie_numerique
WHERE id_contrepartie IN (
    SELECT c.id_contrepartie 
    FROM Contrepartie c
    JOIN Contribution con ON c.id_contribution = con.id_contribution
    WHERE con.id_personne = 101
);

-- Suppression uniquement des contreparties physiques de l'utilisateur 101
DELETE FROM Contrepartie_physique
WHERE id_contrepartie IN (
    SELECT c.id_contrepartie 
    FROM Contrepartie c
    JOIN Contribution con ON c.id_contribution = con.id_contribution
    WHERE con.id_personne = 101
);

-- Suppression uniquement des contreparties globales de l'utilisateur 101
DELETE FROM Contrepartie
WHERE id_contribution IN (
    SELECT id_contribution 
    FROM Contribution 
    WHERE id_personne = 101
);

-- Suppression uniquement des contributions de l'utilisateur 101 
-- (et de ses contreparties associées par ON DELETE CASCADE) 
DELETE FROM Contribution
WHERE id_personne = 101;

-- Suppression des projets dans lesquels l'utilisateur 101 a contribué
DELETE FROM Projet
WHERE id_projet IN (
    SELECT id_projet 
    FROM Contribution 
    WHERE id_personne = 101
);

-- SUPPRESSION TOTALE ET FINALE DE L'UTILISATEUR 101
-- En supprimant de la table Personne, le SGBD supprime automatiquement l'Utilisateur 
-- et nettoie par cascade l'ensemble de ses contributions, contreparties et avis restants.
DELETE FROM Personne 
WHERE id_personne = 101;
