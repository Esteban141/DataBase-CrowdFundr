-- ============================================================================
-- SCRIPT D'INSERTION SQL : THÈME "WAR TECH" (TECHNOLOGIES DE DÉFENSE)
-- Minimum de 10 lignes par table, respectant toutes les contraintes de clés et de types.
-- ============================================================================

-- 1. Table: Utilisateur
-- Contraintes : mail valide (%@%.%), pseudo unique, id_personne PK
INSERT INTO Utilisateur (id_personne, nom, dateNaissance, pseudo, mail) VALUES
(101, 'Kovacs Alexei', '1988-04-12', 'cyber_vanguard', 'alexei.k@vanguard-defense.mil'),
(102, 'Vance Morgan', '1992-08-24', 'aegis_operator', 'm.vance@aegis-tactical.com'),
(103, 'Tanaka Ren', '1985-11-03', 'ronin_tactical', 'rtanaka@jsdf-net.jp'),
(104, 'Dubois Chloé', '1995-01-15', 'overwatch_95', 'chloe.dubois@defense.gouv.fr'),
(105, 'Petrov Dmitry', '1980-07-19', 'iron_curtain', 'dmitry.p@red-security.ru'),
(106, 'Al-Mansoor Tariq', '1990-03-30', 'desert_hawk', 't.mansoor@apex-military.ae'),
(107, 'Chen Wei', '1987-05-14', 'quantum_def', 'w.chen@pla-cyber.cn'),
(108, 'Stern Sarah', '1993-09-22', 'mossad_ghost', 'sstern@israel-defense.gov.il'),
(109, 'O Connor Liam', '1989-12-05', 'celtic_shield', 'loconnor@mod.gov.uk'),
(110, 'Santos Isabella', '1994-06-11', 'amazon_sentry', 'isabella.s@defesa.gov.br');

-- 2. Table: Membre
-- Contraintes : id_personne PK
INSERT INTO Membre (id_personne, nom, dateNaissance, prenom, pays) VALUES
(201, 'Harding', '1979-02-14', 'James', 'United States'),
(202, 'Lindqvist', '1986-07-21', 'Freja', 'Sweden'),
(203, 'Gomez', '1991-10-10', 'Carlos', 'Spain'),
(204, 'Novak', '1983-03-05', 'Jan', 'Poland'),
(205, 'Kim', '1995-12-25', 'Ji-Hoon', 'South Korea'),
(206, 'Müller', '1981-08-18', 'Hans', 'Germany'),
(207, 'Russo', '1988-01-30', 'Elena', 'Italy'),
(208, 'Singh', '1990-05-15', 'Arjun', 'India'),
(209, 'Abe', '1984-09-09', 'Kenji', 'Japan'),
(210, 'Lefevre', '1992-04-03', 'Pierre', 'France');

-- 3. Table: Incubateur
-- Contraintes : id_incubateur PK
INSERT INTO Incubateur (id_incubateur, nom, anneeCreation, budgetAccompagnement) VALUES
(1, 'DARPA Advanced Tech Hub', 2015, 50000000.00),
(2, 'Cyber & Electronic Warfare Lab', 2018, 35000000.00),
(3, 'NATO Innovation Accelerator (DIANA)', 2021, 75000000.00),
(4, 'Starburst Aerospace & Defense', 2012, 25000000.00),
(5, 'Giga-Factory Drone Command', 2019, 15000000.00),
(6, 'DeepTech Armement Cluster', 2016, 42000000.00),
(7, 'Tactical Systems & Robotics Lab', 2017, 28000000.00),
(8, 'Global Security Incubator (GSI)', 2014, 60000000.00),
(9, 'Aero-Space Intelligence Venture', 2020, 33000000.00),
(10, 'Autonomous Warfare Foundations', 2022, 48000000.00);

-- 4. Table: Projet
-- Contraintes : id_projet PK, id_incubateur FK
INSERT INTO Projet (id_projet, titre, description, objectifFinancier, dateLancement, id_incubateur) VALUES
(10, 'Drone Essaim - Aegis-X', 'Système autonome d''essaims de micro-drones de reconnaissance tactique.', 1500000.00, '2024-01-15', 1),
(20, 'Cryptographie Quantique Militaire', 'Algorithmes post-quantiques pour la sécurisation des communications interarmées.', 3000000.00, '2024-03-01', 2),
(30, 'Exosquelette de Combat - Titan-V1', 'Exosquelette motorisé améliorant l''endurance et la charge des fantassins.', 5000000.00, '2023-06-12', 3),
(40, 'IA Stratégique - Ares Mind', 'Intelligence artificielle de prédiction des menaces et d''aide à la décision.', 2500000.00, '2024-05-20', 4),
(50, 'Blindage Intelligent - GrapheneArmor', 'Matériau à base de graphène réactif pour véhicules de combat légers.', 4500000.00, '2023-11-01', 5),
(60, 'Cyber-Shield National v2', 'Système de détection automatique des cyberattaques étatiques sur infrastructures critiques.', 6000000.00, '2024-02-10', 6),
(70, 'Laser Anti-Drone - Helios-9', 'Tourelle laser mobile pour la neutralisation de drones en basse altitude.', 8000000.00, '2023-09-15', 7),
(80, 'Drone Sous-Marin - Neptune-Eye', 'AUV autonome de surveillance des câbles sous-marins de télécommunication.', 3500000.00, '2024-04-05', 8),
(90, 'Système de Visée Casque - IronVision', 'Casque de réalité augmentée intégrant des flux thermiques et de visée tactique.', 2000000.00, '2023-08-24', 9),
(100, 'Réseau Radio Maillé - MeshCom-MIL', 'Système de communication tactique décentralisé résistant au brouillage.', 1200000.00, '2024-01-20', 10),
(110, 'Art de Guerre : Mémoires de l''Ombre', 'Exposition immersive sur l''évolution technologique des conflits modernes.', 50000.00, '2024-06-01', 4),
(120, 'Fresque Murale : Drones pour la Paix', 'Projet artistique de sensibilisation aux dangers de l''automatisation de l''armement.', 15000.00, '2024-05-15', 4),
(130, 'Soutien Cyber - Protection des Réfugiés', 'Plateforme de sécurisation des données des réfugiés en zone de guerre.', 500000.00, '2024-02-01', 8),
(140, 'Démineurs Autonomes - SafeZone', 'Déploiement de robots de déminage dans les anciens théâtres de conflits.', 1000000.00, '2024-03-10', 8);

-- 5. Table: Projet_Tech
-- Contraintes : id_projet PK et FK (héritage de Projet)
INSERT INTO Projet_Tech (id_projet, typeInnovation) VALUES
(10, 'Robotique et Essaims Autonomes'),
(20, 'Cybersécurité Post-Quantique'),
(30, 'Systèmes d''Augmentation Humaine'),
(40, 'Intelligence Artificielle Tactique'),
(50, 'Nanomatériaux et Blindages Réflectifs'),
(60, 'Cybersécurité Civile et Militaire'),
(70, 'Armes à Énergie Dirigée'),
(80, 'Robotique Sous-Marine et Drone'),
(90, 'Réalité Augmentée et Optronique'),
(100, 'Télécommunications Résilientes');

-- 6. Table: Projet_Art
-- Contraintes : id_projet PK et FK (héritage de Projet)
INSERT INTO Projet_Art (id_projet, mediumPrincipal) VALUES
(10, 'Modélisation 3D et Simulation Tactique'),
(20, 'Design Cryptographique Visuel'),
(30, 'Squelette Industriel Conceptuel'),
(40, 'Génération Algorithmique Visuelle'),
(50, 'Sculpture de Matériaux Composites'),
(60, 'Interface Utilisateur Conceptuelle (UI/UX)'),
(70, 'Animation Vectorielle Laser'),
(80, 'Photographie Sous-Marine Documentaire'),
(110, 'Installation Numérique Interactive'),
(120, 'Peinture et Art Urbain');

-- 7. Table: Projet_Social
-- Contraintes : id_projet PK et FK (héritage de Projet)
INSERT INTO Projet_Social (id_projet, region) VALUES
(10, 'Régions Frontalières Pacifique'),
(20, 'Hubs de Données Européens'),
(30, 'Centres de Réhabilitation OTAN'),
(40, 'Bureaux d''Analyse Stratégique Globale'),
(50, 'Zones de Conflits Urbains'),
(60, 'Infrastructures Vitales Nationales'),
(70, 'Bases de Défense Côtière'),
(80, 'Espaces Maritimes Internationaux'),
(130, 'Europe de l''Est'),
(140, 'Moyen-Orient');

-- 8. Table: ONG
-- Contraintes : numEnregistrement PK
INSERT INTO ONG (numEnregistrement, nom, pays) VALUES
('ONG-US-2026-01', 'Shield the Brave Foundation', 'United States'),
('ONG-FR-2026-02', 'Sécurité et Droits Numériques', 'France'),
('ONG-CH-2026-03', 'Croix-Rouge Logistique Défense', 'Switzerland'),
('ONG-UK-2026-04', 'War Child Cyber Protection', 'United Kingdom'),
('ONG-DE-2026-05', 'Demining the Future', 'Germany'),
('ONG-PL-2026-06', 'Borderline Tech Assistance', 'Poland'),
('ONG-UA-2026-07', 'Digital Resilience Fund', 'Ukraine'),
('ONG-CA-2026-08', 'Global Peace & Drone Watch', 'Canada'),
('ONG-AU-2026-09', 'Pacific Security Alliance', 'Australia'),
('ONG-IL-2026-10', 'Tech For Humanity Israel', 'Israel');

-- 9. Table: Soutient
-- Contraintes : id_projet FK (vers Projet_Social), numEnregistrement FK
INSERT INTO Soutient (id_projet, numEnregistrement) VALUES
(10, 'ONG-US-2026-01'),
(20, 'ONG-FR-2026-02'),
(30, 'ONG-US-2026-01'),
(40, 'ONG-CA-2026-08'),
(50, 'ONG-PL-2026-06'),
(60, 'ONG-UA-2026-07'),
(70, 'ONG-AU-2026-09'),
(80, 'ONG-IL-2026-10'),
(130, 'ONG-PL-2026-06'),
(140, 'ONG-DE-2026-05');

-- 10. Table: Contribution
-- Contraintes : id_contribution PK, id_personne FK (Utilisateur), id_projet FK, montant > 0
INSERT INTO Contribution (id_contribution, id_personne, id_projet, date_heure, montant) VALUES
(501, 101, 10, '2024-01-20 14:30:00', 5000.00),
(502, 102, 20, '2024-03-05 09:15:00', 12500.00),
(503, 103, 30, '2024-02-12 18:45:00', 2500.00),
(504, 104, 40, '2024-05-21 11:00:00', 7500.00),
(505, 105, 50, '2023-11-15 16:20:00', 15000.00),
(506, 106, 60, '2024-02-14 22:10:00', 30000.00),
(507, 107, 70, '2023-10-01 08:00:00', 50000.00),
(508, 108, 80, '2024-04-10 13:35:00', 2200.00),
(509, 109, 90, '2023-09-02 10:50:00', 4300.00),
(510, 110, 100, '2024-01-25 17:05:00', 1800.00);

-- 11. Table: Avis
-- Contraintes : id_personne FK, id_projet FK, note entre 1 et 5, PK composite
INSERT INTO Avis (id_personne, id_projet, note, date, commentaire) VALUES
(101, 10, 4.5, '2024-02-01', 'Excellente maniabilité de l''essaim, temps de réponse optimal.'),
(102, 20, 5.0, '2024-03-20', 'Indispensable pour la résilience de nos serveurs tactiques face aux attaques quantiques.'),
(103, 30, 4.0, '2024-03-01', 'L''assistance à la charge lourde réduit considérablement la fatigue sur le terrain.'),
(104, 40, 4.8, '2024-05-28', 'Les analyses prédictives d''Ares Mind ont un taux de précision impressionnant.'),
(105, 50, 3.5, '2023-12-01', 'Efficace contre les petits calibres, mais nécessite des tests contre l''artillerie lourde.'),
(106, 60, 5.0, '2024-03-01', 'Une muraille numérique indispensable pour la protection des réseaux électriques.'),
(107, 70, 4.2, '2023-10-15', 'Destruction propre et nette des cibles de test. Très prometteur.'),
(108, 80, 4.7, '2024-04-20', 'Cartographie des fonds marins très précise, détection acoustique sans faille.'),
(109, 90, 4.0, '2023-09-10', 'La vision thermique superposée change la donne pour le combat de nuit.'),
(110, 100, 4.9, '2024-02-02', 'Réseau stable même en milieu urbain dense et saturé de contre-mesures.');

-- 12. Table: Collaboration
-- Contraintes : id_personne FK (Membre), id_projet FK, PK composite
INSERT INTO Collaboration (id_personne, id_projet, role) VALUES
(201, 10, 'Ingénieur en Systèmes Embarqués Drone'),
(202, 20, 'Chercheur en Cryptographie Post-Quantique'),
(203, 30, 'Spécialiste Biomécanique et Exosquelettes'),
(204, 40, 'Data Scientist - Modélisation des Menaces'),
(205, 50, 'Expert en Science des Matériaux Composites'),
(206, 60, 'Analyste Senior en Cyber-Défense Executive'),
(207, 70, 'Architecte Systèmes d''Armes Optroniques'),
(208, 80, 'Pilote d''Essai de Véhicules Sous-Marins Autonomes'),
(209, 90, 'Développeur Réalité Augmentée et HUD Tactique'),
(210, 100, 'Ingénieur Télécoms Réseaux Militaires Militarisés');

-- 13. Table: Expediteur
-- Contraintes : id_expediteur PK
INSERT INTO Expediteur (id_expediteur, nom, delaisLivraisonMoyen) VALUES
(1001, 'Logistique Défense Express', 2.5),
(1002, 'Tactical Cargo Corp', 4.0),
(1003, 'Global Secure Delivery', 3.0),
(1004, 'Aero-Freight Military Services', 1.5),
(1005, 'SafeHarbor Shipping', 5.5),
(1006, 'Cyber-Physical Transports', 2.0),
(1007, 'Vanguard Supply Chain', 3.5),
(1008, 'Frontline Logistics Network', 1.2),
(1009, 'Overland Armored Couriers', 4.5),
(1010, 'Apex Transit Systems', 2.8);

-- 14. Table: Contrepartie
-- Contraintes : id_contrepartie PK, id_contribution UNIQUE FK
INSERT INTO Contrepartie (id_contrepartie, id_contribution) VALUES
(301, 501),
(302, 502),
(303, 503),
(304, 504),
(305, 505),
(306, 506),
(307, 507),
(308, 508),
(309, 509),
(310, 510);

-- 15. Table: Contrepartie_numerique
-- Contraintes : id_contrepartie PK et FK (héritage)
INSERT INTO Contrepartie_numerique (id_contrepartie, taille, format) VALUES
(301, 450.50, 'ZIP/CAD-Model'),
(302, 12.00, 'PDF/Specification'),
(303, 105.00, 'MP4/Training-Video'),
(304, 2048.00, 'ISO/AI-Weights'),
(305, 320.00, 'RAW/Data-Analysis'),
(306, 85.00, 'EXE/Patch-Log'),
(307, 1500.00, 'BIN/Firmware'),
(308, 45.00, 'CSV/Telemetry'),
(309, 75.20, 'APK/HUD-App'),
(310, 5.50, 'CONFIG/Network');

-- 16. Table: Contrepartie_physique
-- Contraintes : id_contrepartie PK et FK (héritage), id_expediteur FK
INSERT INTO Contrepartie_physique (id_contrepartie, poidsEstime, fraisLivraison, id_expediteur) VALUES
(301, 1.20, 15.00, 1001),
(302, 0.50, 8.50, 1002),
(303, 25.00, 120.00, 1003),
(304, 0.10, 5.00, 1004),
(305, 14.50, 75.00, 1005),
(306, 0.20, 12.00, 1006),
(307, 150.00, 450.00, 1007),
(308, 8.50, 45.00, 1008),
(309, 2.10, 18.50, 1009),
(310, 0.80, 14.00, 1010);
