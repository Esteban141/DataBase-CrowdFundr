-- ============================================================================
-- SCRIPT UPDATE
-- ============================================================================

-- 1. Personne
UPDATE Personne
SET nom = 'Kovacs-Prime',
    prenom = 'Alexei-X'
WHERE id_personne = 101;

-- 2. Utilisateur
UPDATE Utilisateur
SET pseudo = 'cyber_vanguard_2026',
    mail = 'alexei.updated@vanguard-defense.mil'
WHERE id_personne = 101;

-- 3. Membre
UPDATE Membre
SET pays = 'Canada'
WHERE id_personne = 201;

-- 4. Incubateur
UPDATE Incubateur
SET budgetAccompagnement = 55000000.00
WHERE id_incubateur = 1;

-- 5. Projet
UPDATE Projet
SET description = 'Version améliorée du système autonome d’essaims de drones.',
    objectifFinancier = 2000000.00
WHERE id_projet = 1;

-- 6. Projet_Tech
UPDATE Projet_Tech
SET typeInnovation = 'Robotique autonome avancée'
WHERE id_projet = 1;

-- 7. Projet_Art
UPDATE Projet_Art
SET mediumPrincipal = 'Installation immersive VR'
WHERE id_projet = 11;

-- 8. Projet_Social
UPDATE Projet_Social
SET region = 'Europe Centrale et de l’Est'
WHERE id_projet = 21;

-- 9. ONG
UPDATE ONG
SET pays = 'France'
WHERE numEnregistrement = 'ONG-US-2026-01';

-- 10. Soutient
UPDATE Soutient
SET numEnregistrement = 'ONG-DE-2026-05'
WHERE id_projet = 21 AND numEnregistrement = 'ONG-FR-2026-02';

-- 11. Contribution
UPDATE Contribution
SET montant = 6000.00
WHERE id_contribution = 501;

-- 12. Avis
UPDATE Avis
SET note = 4.7,
    commentaire = 'Très bon système, amélioration notable.'
WHERE id_personne = 101 AND id_projet = 1;

-- 13. Collaboration
UPDATE Collaboration
SET role = 'Lead Engineer Drone Swarm Systems'
WHERE id_personne = 201 AND id_projet = 1;

-- 14. Expediteur
UPDATE Expediteur
SET delaisLivraisonMoyen = 2.2
WHERE id_expediteur = 1001;

-- 15. Contrepartie
UPDATE Contrepartie
SET id_contribution = 601
WHERE id_contrepartie = 301;

-- 16. Contrepartie_numerique
UPDATE Contrepartie_numerique
SET format = 'ZIP/Updated-CAD'
WHERE id_contrepartie = 301;

-- 17. Contrepartie_physique
UPDATE Contrepartie_physique
SET fraisLivraison = 20.00
WHERE id_contrepartie = 301;
