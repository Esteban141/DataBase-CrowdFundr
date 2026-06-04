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