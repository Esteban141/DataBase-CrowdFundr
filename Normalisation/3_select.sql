-- ============================================================================
-- 1. SELECT ALL SUR CHACUNE DE NOS TABLES
-- ============================================================================

-- Personnes
SELECT * FROM Personne;
SELECT * FROM Utilisateur;
SELECT * FROM Membre;

-- Projet / incubateurs 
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

-- ============================================================================
-- 2. INFOS CONCERNANT L'USER 101
-- ============================================================================

-- Contributions
SELECT * FROM Contribution 
WHERE id_personne = 101;

-- Contreparties
SELECT c.* FROM Contrepartie c
JOIN Contribution con ON c.id_contribution = con.id_contribution
WHERE con.id_personne = 101;

-- Avis
SELECT * FROM Avis 
WHERE id_personne = 101;

-- Projets soutenus
SELECT DISTINCT p.* FROM Projet p
JOIN Contribution con ON p.id_projet = con.id_projet
WHERE con.id_personne = 101;

-- Resume global
SELECT 
    u.id_personne, 
    pers.nom AS nom_utilisateur, 
    pers.prenom AS prenom_utilisateur,
    u.pseudo, 
    u.mail, 
    pers.dateNaissance,
    p.id_projet, 
    p.titre AS titre_projet,
    con.id_contribution, 
    con.montant AS montant_contrib, 
    con.date_heure AS date_contrib,
    c.id_contrepartie,
    cn.format AS format_numerique, 
    cn.taille AS taille_numerique_mo,
    cp.poidsEstime AS poids_physique_kg, 
    cp.fraisLivraison, 
    e.nom AS nom_expediteur,
    a.note AS note_attribuee, 
    a.date AS date_avis, 
    a.commentaire AS commentaire_laisse
FROM Utilisateur u
JOIN Personne pers ON u.id_personne = pers.id_personne
LEFT JOIN Contribution con ON u.id_personne = con.id_personne
LEFT JOIN Projet p ON con.id_projet = p.id_projet
LEFT JOIN Contrepartie c ON con.id_contribution = c.id_contribution
LEFT JOIN Contrepartie_numerique cn ON c.id_contrepartie = cn.id_contrepartie
LEFT JOIN Contrepartie_physique cp ON c.id_contrepartie = cp.id_contrepartie
LEFT JOIN Expediteur e ON cp.id_expediteur = e.id_expediteur
LEFT JOIN Avis a ON u.id_personne = a.id_personne AND p.id_projet = a.id_projet
WHERE u.id_personne = 101;

-- ============================================================================
-- 3. QUESTIONS / BESOINS METIER
-- ============================================================================

-- Q1 : Projets d'art financés avec succès et co-créés par Carlos Gomez et Jan Novak
SELECT         
    p.id_projet,         
    p.titre,         
    p.objectifFinancier,         
    SUM(c.montant) AS total_recolte
FROM Projet p
JOIN Projet_Art pa ON p.id_projet = pa.id_projet
JOIN Contribution c ON p.id_projet = c.id_projet
JOIN Collaboration col1 ON p.id_projet = col1.id_projet
JOIN Personne pers1 ON col1.id_personne = pers1.id_personne 
    AND pers1.nom = 'Gomez' AND pers1.prenom = 'Carlos'
JOIN Collaboration col2 ON p.id_projet = col2.id_projet
JOIN Personne pers2 ON col2.id_personne = pers2.id_personne 
    AND pers2.nom = 'Novak' AND pers2.prenom = 'Jan'
GROUP BY p.id_projet, p.titre, p.objectifFinancier
HAVING SUM(c.montant) > p.objectifFinancier;

-- Q2 : Moyenne des notes des projets sociaux soutenus par l'ONG "Digital Resilience Fund" (> 50€)
SELECT         
    p.id_projet,         
    p.titre,         
    ROUND(AVG(a.note), 2) AS moyenne_notes
FROM Projet p
JOIN Projet_Social ps ON p.id_projet = ps.id_projet
JOIN Soutient s ON p.id_projet = s.id_projet
JOIN ONG o ON s.numEnregistrement = o.numEnregistrement
JOIN Avis a ON p.id_projet = a.id_projet
JOIN Contribution con ON a.id_projet = con.id_projet AND a.id_personne = con.id_personne
WHERE o.nom = 'Digital Resilience Fund'
  AND con.montant > 50.00
GROUP BY p.id_projet, p.titre;

-- Q3 : Nb utilisateurs par projet et incubateur livrés par "Logistique Défense Express"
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
