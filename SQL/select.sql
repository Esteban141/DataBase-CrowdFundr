--SELECT ALL

--Personnes
SELECT * FROM Utilisateur;
SELECT * FROM Membre;
--Projet/ incubateurs 
SELECT * FROM Incubateur;
SELECT * FROM Projet;
SELECT * FROM Projet_Tech;
SELECT * FROM Projet_Art;
SELECT * FROM Projet_Social;
-- ONG et Interventions
SELECT * FROM ONG;
SELECT * FROM Soutient;
SELECT * FROM Collaboration;
-- Engagement des utilisateurs
SELECT * FROM Contribution;
SELECT * FROM Avis;
-- Contreparties et Logistique
SELECT * FROM Expediteur;
SELECT * FROM Contrepartie;
SELECT * FROM Contrepartie_numerique;
SELECT * FROM Contrepartie_physique;


--SELECT WHERE ID =x sur Utilisateur/Projet/Avis/Projet/Contribution 
--Utilisateur 
SELECT * FROM Utilisateur 
WHERE id_personne = 101;

--Projet
SELECT * FROM Projet 
WHERE id_projet = 1;

--Contrepartie 
SELECT * FROM Contrepartie 
WHERE id_contrepartie = 301;

--Avis
SELECT * FROM Avis 
WHERE id_personne = 101 AND id_projet = 1;

--Contribution
SELECT * FROM Contribution 
WHERE id_contribution = 501;


-- QUESTIONS / BESOIN 
-- Q1
SELECT 
    p.id_projet, 
    p.titre, 
    p.objectifFinancier, 
    SUM(c.montant) AS total_recolte
FROM Projet p
JOIN Projet_Art pa ON p.id_projet = pa.id_projet
JOIN Contribution c ON p.id_projet = c.id_projet
WHERE p.id_projet IN (
    SELECT col.id_projet 
    FROM Collaboration col 
    JOIN Membre m ON col.id_personne = m.id_personne
    WHERE m.nom = 'Gomez' AND m.prenom = 'Carlos'
)
AND p.id_projet IN (
    SELECT col.id_projet 
    FROM Collaboration col 
    JOIN Membre m ON col.id_personne = m.id_personne
    WHERE m.nom = 'Novak' AND m.prenom = 'Jan'
)
GROUP BY p.id_projet, p.titre, p.objectifFinancier
HAVING SUM(c.montant) > p.objectifFinancier;
-- Q2
SELECT 
    p.id_projet, 
    p.titre, 
    ROUND(AVG(a.note)::numeric, 2) AS moyenne_notes
FROM Projet p
JOIN Projet_Social ps ON p.id_projet = ps.id_projet
JOIN Soutient s ON p.id_projet = s.id_projet
JOIN ONG o ON s.numEnregistrement = o.numEnregistrement
JOIN Avis a ON p.id_projet = a.id_projet
WHERE o.nom = 'Digital Resilience Fund'
  AND EXISTS (
      SELECT 1 
      FROM Contribution con
      WHERE con.id_projet = p.id_projet 
        AND con.id_personne = a.id_personne 
        AND con.montant > 50.00
  )
GROUP BY p.id_projet, p.titre;
-- Q3
SELECT 
    p.id_projet, 
    p.titre, 
    i.nom AS nom_incubateur, 
    COUNT(DISTINCT con.id_personne) AS nb_utilisateurs_transporteur
FROM Projet p
JOIN Incubateur i ON p.id_incubateur = i.id_incubateur
JOIN Contribution con ON p.id_projet = con.id_projet
JOIN Contrepartie c ON con.id_contribution = c.id_contribution
JOIN Contrepartie_physique cp ON c.id_contrepartie = cp.id_contrepartie
JOIN Expediteur e ON cp.id_expediteur = e.id_expediteur
WHERE e.nom = 'Logistique Défense Express'
GROUP BY p.id_projet, p.titre, i.nom
ORDER BY nb_utilisateurs_transporteur DESC;
