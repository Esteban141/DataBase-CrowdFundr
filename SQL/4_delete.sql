-- DELETE ALL SUR CHACUNE DE NOS TABLES

DELETE FROM Utilisateur;
/*
Cascade automatique :
    - Contribution
    - Contrepartie
    - Contrepartie_numerique
    - Contrepartie_physique
    - Avis
*/

DELETE FROM Membre;
/*
Cascade automatique :
    - Collaboration
*/

DELETE FROM Projet;
/*
Cascade automatique :
    - Projet_Tech
    - Projet_Art
    - Projet_Social
    - Soutient
    - Contribution
    - Avis
    - Collaboration
    - Contrepartie
    - Contrepartie_numerique
    - Contrepartie_physique
*/

DELETE FROM ONG;
/*
Cascade automatique :
    - Soutient
*/

DELETE FROM Incubateur;
-- Aucune cascade particulière ici, les projets doivent déjà avoir été supprimés

DELETE FROM Expediteur;
/*
Cascade automatique :
    - Contrepartie_physique (En principe déjà supprimé si DELETE FROM Projet; déjà exécuté)
*/



--DELETE WHERE ID =x sur Utilisateur / Avis / Projet / Contrepartie / Contribution

-- Suppression de l'utilisateur 101 (et de toutes ses données ON CASCADE) 
DELETE FROM Utilisateur 
WHERE id_personne = 101;

-- Suppression du projet 1 (et de toutes ses données ON CASCADE) 
DELETE FROM Projet 
WHERE id_projet = 1;

-- Suppression de la contrepartie 301 (et de toutes ses données ON CASCADE) 
DELETE FROM Contrepartie 
WHERE id_contrepartie = 301;

-- Suppression de la contribution 501 (et de toutes ses données ON CASCADE) 
DELETE FROM Contribution
WHERE id_contribution = 501

-- Suppression de l'avis de la personne 101 pour le projet 1
DELETE FROM Avis 
WHERE id_personne = 101 AND id_projet = 1;