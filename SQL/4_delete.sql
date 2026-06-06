--DELETE WHERE ID =x sur Utilisateur/Projet/Avis/Projet/Contribution 
--Utilisateur 
DELETE FROM Utilisateur 
WHERE id_personne = 101;

--Projet
DELETE FROM Projet 
WHERE id_projet = 1;

--Contrepartie 
DELETE FROM Contrepartie 
WHERE id_contrepartie = 301;

--Avis
DELETE FROM Avis 
WHERE id_personne = 101 AND id_projet = 1;

--Contribution
DELETE FROM Contribution
WHERE id_contribution = 501
