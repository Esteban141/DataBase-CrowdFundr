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



--DELETE WHERE ID =x sur Utilisateur / Avis / Projet / Contrepartie / Contribution / Collaboration

-- Suppresionn des collaboration de l'utilisateur 101
DELETE FROM Collaboration 
WHERE id_personne = 101;

-- Suppression des avis de la personne 101
DELETE FROM Avis 
WHERE id_personne = 101;

-- Suppression des contributions de l'utilisateur 101 (et de toutes ses données ON CASCADE) 
DELETE FROM Contribution
WHERE id_personne = 101;

-- Suppresion des contreparties numériques de l'utilisateur 101
DELETE FROM Contrepartie_numerique
USING Contrepartie c, Contribution con
WHERE Contrepartie_numerique.id_contrepartie = c.id_contrepartie
AND c.id_contribution = con.id_contribution
AND con.id_personne = 101;

-- Suppresion des contreparties physiques de l'utilisateur 101
DELETE FROM Contrepartie_physique
USING Contrepartie c, Contribution con
WHERE Contrepartie_physique.id_contrepartie = c.id_contrepartie
AND c.id_contribution = con.id_contribution
AND con.id_personne = 101;

-- Suppresion de toutes les contreparites de l'utilisateur 101 (ne supprime rien, si exectuer après les 2 précédentes)
DELETE FROM Contrepartie
USING Contribution con
WHERE Contrepartie.id_contribution = con.id_contribution
AND con.id_personne = 101;

-- Suppression des projets de l'utilisateur 101 
DELETE FROM Projet
USING Collaboration c
WHERE Projet.id_projet = c.id_projet
AND c.id_personne = 101;

-- Suppression de l'utilisateur 101 (et de toutes ses données ON CASCADE) 
DELETE FROM Utilisateur 
WHERE id_personne = 101;




