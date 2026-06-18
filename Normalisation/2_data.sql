-- ============================================================================
-- SCRIPT INSERTION DE DONNÉES
-- ============================================================================

-- 1. Personne
INSERT INTO Personne (id_personne, nom, prenom, dateNaissance) VALUES
(101, 'Kovacs', 'Alexei', '1988-04-12'),
(102, 'Vance', 'Morgan', '1992-08-24'),
(103, 'Tanaka', 'Ren', '1985-11-03'),
(104, 'Dubois', 'Chloé', '1995-01-15'),
(105, 'Petrov', 'Dmitry', '1980-07-19'),
(106, 'Al-Mansoor', 'Tariq', '1990-03-30'),
(107, 'Chen', 'Wei', '1987-05-14'),
(108, 'Stern', 'Sarah', '1993-09-22'),
(109, 'O Connor', 'Liam', '1989-12-05'),
(110, 'Santos', 'Isabella', '1994-06-11'),
(201, 'Harding', 'James', '1979-02-14'),
(202, 'Lindqvist', 'Freja', '1986-07-21'),
(203, 'Gomez', 'Carlos', '1991-10-10'),
(204, 'Novak', 'Jan', '1983-03-05'),
(205, 'Kim', 'Ji-Hoon', '1995-12-25'),
(206, 'Müller', 'Hans', '1981-08-18'),
(207, 'Russo', 'Elena', '1988-01-30'),
(208, 'Singh', 'Arjun', '1990-05-15'),
(209, 'Abe', 'Kenji', '1984-09-09'),
(210, 'Lefevre', 'Pierre', '1992-04-03');

-- 2. Utilisateur
INSERT INTO Utilisateur (id_personne, pseudo, mail) VALUES
(101, 'cyber_vanguard', 'alexei.k@vanguard-defense.mil'),
(102, 'aegis_operator', 'm.vance@aegis-tactical.com'),
(103, 'ronin_tactical', 'rtanaka@jsdf-net.jp'),
(104, 'overwatch_95', 'chloe.dubois@defense.gouv.fr'),
(105, 'iron_curtain', 'dmitry.p@red-security.ru'),
(106, 'desert_hawk', 't.mansoor@apex-military.ae'),
(107, 'quantum_def', 'w.chen@pla-cyber.cn'),
(108, 'mossad_ghost', 'sstern@israel-defense.gov.il'),
(109, 'celtic_shield', 'loconnor@mod.gov.uk'),
(110, 'amazon_sentry', 'isabella.s@defesa.gov.br');

-- 3. Membre
INSERT INTO Membre (id_personne, pays) VALUES
(201, 'United States'),
(202, 'Sweden'),
(203, 'Spain'),
(204, 'Poland'),
(205, 'South Korea'),
(206, 'Germany'),
(207, 'Italy'),
(208, 'India'),
(209, 'Japan'),
(210, 'France');

-- 4. Incubateur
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

-- 5. Projet
INSERT INTO Projet (id_projet, titre, description, objectifFinancier, dateLancement, id_incubateur) VALUES
(1, 'Drone Essaim - Aegis-X', 'Système autonome d''essaims de micro-drones de reconnaissance.', 1500000.00, '2024-01-15', 1),
(2, 'Cryptographie Quantique Militaire', 'Algorithmes de sécurisation des communications interarmées.', 3000000.00, '2024-03-01', 2),
(3, 'Exosquelette de Combat - Titan-V1', 'Exosquelette motorisé améliorant la charge des fantassins.', 5000000.00, '2023-06-12', 3),
(4, 'IA Stratégique - Ares Mind', 'Intelligence artificielle de prédiction des menaces tactiques.', 2500000.00, '2024-05-20', 4),
(5, 'Blindage Intelligent - GrapheneArmor', 'Matériau à base de graphène réactif pour véhicules légers.', 4500000.00, '2023-11-01', 5),
(6, 'Cyber-Shield National v2', 'Système de détection automatique des cyberattaques étatiques.', 6000000.00, '2024-02-10', 6),
(7, 'Laser Anti-Drone - Helios-9', 'Tourelle laser mobile pour la neutralisation de drones.', 8000000.00, '2023-09-15', 7),
(8, 'Drone Sous-Marin - Neptune-Eye', 'AUV autonome de surveillance des câbles sous-marins.', 3500000.00, '2024-04-05', 8),
(9, 'Système de Visée Casque - IronVision', 'Casque de réalité augmentée à flux thermique intégré.', 2000000.00, '2023-08-24', 9),
(10, 'Réseau Radio Maillé - MeshCom-MIL', 'Système de communication tactique décentralisé.', 1200000.00, '2024-01-20', 10),
(11, 'Exposition Mémoires de l''Ombre', 'Parcours artistique immersif sur la guerre électronique.', 50000.00, '2024-06-01', 4),
(12, 'Fresque : Drones pour la Paix', 'Oeuvre picturale dénonçant l''automatisation des conflits.', 15000.00, '2024-05-15', 4),
(13, 'Symphonie Algorithmique Ares', 'Création sonore générée à partir de flux de données radars.', 20000.00, '2024-02-18', 2),
(14, 'Sculpture Métallique Shrapnel', 'Art abstrait conçu à partir de débris de blindages testés.', 35000.00, '2023-10-12', 5),
(15, 'Cyber Art : Code Source Oublié', 'Visualisation esthétique de virus informatiques neutralisés.', 12000.00, '2024-04-01', 6),
(16, 'Documentaire Holographique Sub-Sea', 'Production vidéo sur la surveillance des abysses.', 75000.00, '2024-05-02', 8),
(17, 'Design d''Armure : Projet Walkyrie', 'Concept-art et ergonomie visuelle des équipements du futur.', 40000.00, '2023-11-20', 3),
(18, 'Interface : L''Illusion du Contrôle', 'Galerie de concepts graphiques d''interfaces de tir d''IHM.', 18000.00, '2024-01-10', 9),
(19, 'Cinématique Laser : Spectre', 'Spectacle de projection laser modulant des frequencies tactiques.', 60000.00, '2023-12-05', 7),
(20, 'Lumières de l''Essaim', 'Ballet lumineux de drones de loisir reprogrammés en oeuvre visuelle.', 90000.00, '2024-03-12', 1),
(21, 'Soutien Cyber - Réfugiés', 'Plateforme de sécurisation des données des populations déplacées.', 500000.00, '2024-02-01', 8),
(22, 'Démineurs Autonomes - SafeZone', 'Déploiement de robots civils pour le déminage humanitaire.', 1000000.00, '2024-03-10', 8),
(23, 'Reconversion Tactique', 'Formation de vétérans blessés aux métiers de la cybersécurité.', 300000.00, '2024-01-11', 3),
(24, 'Alerte Drone Civile', 'Application citoyenne de signalement de drones en zones de guerre.', 150000.00, '2024-04-20', 10),
(25, 'Réseau d''Urgence Mesh', 'Déploiement de routeurs radio pour les hôpitaux de campagne.', 250000.00, '2024-02-15', 10),
(26, 'Énergie Mobile Humanitaire', 'Générateurs tactiques sécurisés pour zones sans électricité.', 400000.00, '2023-09-01', 5),
(27, 'Éducation Cyber-Défense Jeunes', 'Sensibilisation aux guerres informationnelles et fake news.', 80000.00, '2024-05-01', 6),
(28, 'Cartographie des Risques Laser', 'Analyse sociale de l''impact environnemental des armes à énergie.', 120000.00, '2023-11-14', 7),
(29, 'IA Éthique & Droit de la Guerre', 'Think-tank soutenu par IA sur les limites des systèmes autonomes.', 200000.00, '2024-03-22', 4),
(30, 'Secours Augmenté', 'Don d''exosquelettes légers pour les équipes de secours d''urgence.', 650000.00, '2023-07-19', 3);

-- 6. Projet_Tech
INSERT INTO Projet_Tech (id_projet, typeInnovation) VALUES
(1, 'Robotique et Essaims Autonomes'),
(2, 'Cybersécurité Post-Quantique'),
(3, 'Systèmes d''Augmentation Humaine'),
(4, 'Intelligence Artificielle Tactique'),
(5, 'Nanomatériaux et Blindages Réflectifs'),
(6, 'Cybersécurité Civile et Militaire'),
(7, 'Armes à Énergie Dirigée'),
(8, 'Robotique Sous-Marine et Drone'),
(9, 'Réalité Augmentée et Optronique'),
(10, 'Télécommunications Résilientes');

-- 7. Projet_Art
INSERT INTO Projet_Art (id_projet, mediumPrincipal) VALUES
(11, 'Installation Numérique Interactive'),
(12, 'Peinture et Art Urbain'),
(13, 'Composition Sonore et Synthèse Interférentielle'),
(14, 'Sculpture Industrielle de Seconde Vie'),
(15, 'Art Algorithmique Statique'),
(16, 'Production Vidéo Holographique'),
(17, 'Modélisation 3D Conceptuelle'),
(18, 'Interface Graphique Éphémère (UI/UX)'),
(19, 'Art Cinétique Optique Laser'),
(20, 'Performance Mobile Lumineuse');

-- 8. Projet_Social
INSERT INTO Projet_Social (id_projet, region) VALUES
(21, 'Europe de l''Est'),
(22, 'Moyen-Orient'),
(23, 'Régions Atlantiques (Centres de Soins)'),
(24, 'Zones de Conflits Actives'),
(25, 'Territoires Isolés Non Connectés'),
(26, 'Afrique Subsaharienne'),
(27, 'Écoles et Universités d''Europe'),
(28, 'Bases de Défense Côtière Pacifique'),
(29, 'Centres Internationaux d''Arbitrage'),
(30, 'Zones de Catastrophes Humanitaires');

-- 9. ONG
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

-- 10. Soutient
INSERT INTO Soutient (id_projet, numEnregistrement) VALUES
(21, 'ONG-FR-2026-02'),
(21, 'ONG-PL-2026-06'),
(21, 'ONG-UA-2026-07'),
(22, 'ONG-DE-2026-05'),
(22, 'ONG-CH-2026-03'),
(23, 'ONG-US-2026-01'),
(24, 'ONG-CA-2026-08'),
(25, 'ONG-UK-2026-04'),
(26, 'ONG-CH-2026-03'),
(30, 'ONG-IL-2026-10');

-- 11. Contribution
INSERT INTO Contribution (id_contribution, id_personne, id_projet, date_heure, montant) VALUES
(501, 101, 1, '2024-01-20 14:30:00', 5000.00),
(502, 102, 2, '2024-03-05 09:15:00', 12500.00),
(503, 103, 3, '2024-02-12 18:45:00', 2500.00),
(504, 104, 4, '2024-05-21 11:00:00', 7500.00),
(505, 105, 5, '2023-11-15 16:20:00', 15000.00),
(506, 106, 6, '2024-02-14 22:10:00', 30000.00),
(507, 107, 7, '2023-10-01 08:00:00', 50000.00),
(508, 108, 8, '2024-04-10 13:35:00', 2200.00),
(509, 109, 9, '2023-09-02 10:50:00', 4300.00),
(510, 110, 10, '2024-01-25 17:05:00', 1800.00),
(601, 101, 11, '2024-06-05 10:00:00', 55000.00),
(602, 102, 21, '2024-03-01 12:00:00', 100.00);

-- 12. Avis
INSERT INTO Avis (id_personne, id_projet, note, date, commentaire) VALUES
(101, 1, 4.5, '2024-02-01', 'Excellente maniabilité de l''essaim.'),
(102, 2, 5.0, '2024-03-20', 'Indispensable pour la résilience de nos serveurs tactiques.'),
(103, 3, 4.0, '2024-03-01', 'L''assistance à la charge lourde réduit la fatigue.'),
(104, 4, 4.8, '2024-05-28', 'Taux de précision prédictive de premier ordre.'),
(105, 5, 3.5, '2023-12-01', 'Efficace contre les éclats, léger à porter.'),
(106, 6, 5.0, '2024-03-01', 'Une muraille numérique indispensable.'),
(107, 7, 4.2, '2023-10-15', 'Destruction propre des cibles drones d''exercice.'),
(108, 8, 4.7, '2024-04-20', 'Détection acoustique sous-marine sans faille.'),
(109, 9, 4.0, '2023-09-10', 'La vision thermique superposée est excellente.'),
(110, 10, 4.9, '2024-02-02', 'Réseau stable même en milieu fortement brouillé.'),
(102, 21, 4.5, '2024-03-10', 'Initiative vitale pour la protection des données des réfugiés.');

-- 13. Collaboration
INSERT INTO Collaboration (id_personne, id_projet, role) VALUES
(201, 1, 'Ingénieur en Systèmes Embarqués Drone'),
(202, 2, 'Chercheur en Cryptographie Post-Quantique'),
(203, 3, 'Spécialiste Biomécanique et Exosquelettes'),
(204, 4, 'Data Scientist - Modélisation des Menaces'),
(205, 5, 'Expert en Science des Matériaux Composites'),
(206, 6, 'Analyste Senior en Cyber-Défense'),
(207, 7, 'Architecte Systèmes d''Armes Optroniques'),
(208, 8, 'Pilote d''Essai AUV'),
(209, 9, 'Développeur Réalité Augmentée HUD'),
(210, 10, 'Ingénieur Télécoms Réseaux Militaires'),
(203, 11, 'Directeur Artistique'),
(204, 11, 'Scénographe');

-- 14. Expediteur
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

-- 15. Contrepartie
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

-- 16. Contrepartie_numerique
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

-- 17. Contrepartie_physique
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

-- 18. Synchronisation des séquences (SERIAL)
SELECT setval(pg_get_serial_sequence('Personne', 'id_personne'), COALESCE(MAX(id_personne), 1)) FROM Personne;
SELECT setval(pg_get_serial_sequence('Incubateur', 'id_incubateur'), COALESCE(MAX(id_incubateur), 1)) FROM Incubateur;
SELECT setval(pg_get_serial_sequence('Projet', 'id_projet'), COALESCE(MAX(id_projet), 1)) FROM Projet;
SELECT setval(pg_get_serial_sequence('Contribution', 'id_contribution'), COALESCE(MAX(id_contribution), 1)) FROM Contribution;
SELECT setval(pg_get_serial_sequence('Expediteur', 'id_expediteur'), COALESCE(MAX(id_expediteur), 1)) FROM Expediteur;
SELECT setval(pg_get_serial_sequence('Contrepartie', 'id_contrepartie'), COALESCE(MAX(id_contrepartie), 1)) FROM Contrepartie;

