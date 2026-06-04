-- =====================================================
-- UTILISATEUR
-- =====================================================

INSERT INTO Utilisateur VALUES
(1,'Martin Dupont','1985-03-12','DroneMaster','martin@wartech.com'),
(2,'Sarah Klein','1990-07-21','CyberShield','sarah@wartech.com'),
(3,'Lucas Bernard','1988-01-14','TacticalAI','lucas@wartech.com'),
(4,'Emma Rossi','1995-09-02','ReconX','emma@wartech.com'),
(5,'John Miller','1982-06-18','DefenseOps','john@wartech.com'),
(6,'Sophie Lambert','1993-12-08','DroneEye','sophie@wartech.com'),
(7,'Alex Novak','1987-04-27','SecureLink','alex@wartech.com'),
(8,'Nina Petrova','1991-11-15','BattleNet','nina@wartech.com'),
(9,'Tom Fischer','1984-08-19','WarVision','tom@wartech.com'),
(10,'Julie Martin','1996-05-25','IronIntel','julie@wartech.com');

-- =====================================================
-- MEMBRE
-- =====================================================

INSERT INTO Membre VALUES
(101,'Durand','1980-01-10','Antoine','France'),
(102,'Meyer','1982-04-12','Clara','Germany'),
(103,'Johnson','1978-07-18','Michael','USA'),
(104,'Silva','1985-02-28','Pedro','Brazil'),
(105,'Kowalski','1987-09-01','Anna','Poland'),
(106,'Ivanov','1983-06-15','Dmitri','Bulgaria'),
(107,'Yamamoto','1989-11-30','Kenji','Japan'),
(108,'Kim','1990-03-05','Min','South Korea'),
(109,'Garcia','1986-08-21','Carlos','Spain'),
(110,'Wilson','1984-12-09','Emily','UK');

-- =====================================================
-- INCUBATEUR
-- =====================================================

INSERT INTO Incubateur VALUES
(1,'Defense Innovation Hub',2010,5000000.00),
(2,'Cyber Warfare Lab',2014,3200000.00),
(3,'Autonomous Systems Center',2012,4700000.00),
(4,'Strategic AI Accelerator',2018,2900000.00),
(5,'Future Combat Tech',2016,4100000.00),
(6,'Military Robotics Lab',2011,3800000.00),
(7,'Secure Communications Hub',2015,2600000.00),
(8,'Advanced Recon Center',2013,3500000.00),
(9,'Tactical Data Institute',2019,2200000.00),
(10,'Battlefield Innovation Center',2020,1800000.00);

-- =====================================================
-- PROJET
-- =====================================================

INSERT INTO Projet VALUES
(1,'Falcon Drone Swarm','Essaim autonome de drones tactiques',1500000,'2025-01-15',1),
(2,'Cyber Fortress','Protection cybernétique militaire avancée',900000,'2025-02-01',2),
(3,'Sentinel AI','IA de détection des menaces',1200000,'2025-02-20',4),
(4,'Ghost Recon System','Surveillance intelligente du champ de bataille',1800000,'2025-03-05',8),
(5,'Titan UGV','Véhicule terrestre autonome armé',2500000,'2025-03-18',6),
(6,'Quantum Tactical Network','Communication tactique sécurisée',1400000,'2025-04-02',7),
(7,'Iron Shield','Défense anti-drone automatisée',1300000,'2025-04-15',5),
(8,'Deep Radar Analytics','Analyse IA de données radar',1100000,'2025-05-01',9),
(9,'Night Hawk','Vision nocturne augmentée',850000,'2025-05-20',8),
(10,'Battle Command AI','Assistant stratégique pour états-majors',2000000,'2025-06-01',4);

-- =====================================================
-- PROJET_TECH
-- =====================================================

INSERT INTO Projet_Tech VALUES
(1,'Drone Swarm'),
(2,'Cybersecurity'),
(3,'Artificial Intelligence'),
(4,'Battlefield Surveillance'),
(5,'Military Robotics'),
(6,'Secure Communications'),
(7,'Counter-Drone System'),
(8,'Radar Intelligence'),
(9,'Night Vision'),
(10,'Decision Support AI');

-- =====================================================
-- ONG
-- =====================================================

INSERT INTO ONG VALUES
('ONG001','Veterans Support Network','USA'),
('ONG002','Defense Education Initiative','France'),
('ONG003','Cyber Awareness Foundation','Germany'),
('ONG004','Military Families Aid','UK'),
('ONG005','Humanitarian Logistics Org','Canada'),
('ONG006','Technology For Peace','Belgium'),
('ONG007','Digital Resilience Group','Netherlands'),
('ONG008','Global Security Research','Switzerland'),
('ONG009','Strategic Studies Association','Spain'),
('ONG010','Future Defense Society','Italy');

-- =====================================================
-- PROJET_SOCIAL
-- =====================================================

INSERT INTO Projet_Social VALUES
(101,'Europe'),
(102,'North America'),
(103,'Asia'),
(104,'Africa'),
(105,'Europe'),
(106,'South America'),
(107,'Middle East'),
(108,'Asia-Pacific'),
(109,'Europe'),
(110,'Global');

-- =====================================================
-- SOUTIENT
-- =====================================================

INSERT INTO Soutient VALUES
(101,'ONG001'),
(102,'ONG002'),
(103,'ONG003'),
(104,'ONG004'),
(105,'ONG005'),
(106,'ONG006'),
(107,'ONG007'),
(108,'ONG008'),
(109,'ONG009'),
(110,'ONG010');

-- =====================================================
-- CONTRIBUTION
-- =====================================================

INSERT INTO Contribution VALUES
(1,1,1,'2025-06-01 09:00:00',5000),
(2,2,2,'2025-06-01 10:00:00',3000),
(3,3,3,'2025-06-01 11:00:00',7000),
(4,4,4,'2025-06-01 12:00:00',2500),
(5,5,5,'2025-06-01 13:00:00',10000),
(6,6,6,'2025-06-01 14:00:00',4500),
(7,7,7,'2025-06-01 15:00:00',3500),
(8,8,8,'2025-06-01 16:00:00',6000),
(9,9,9,'2025-06-01 17:00:00',2800),
(10,10,10,'2025-06-01 18:00:00',12000);

-- =====================================================
-- AVIS
-- =====================================================

INSERT INTO Avis VALUES
(1,1,5,'2025-06-02','Projet très prometteur'),
(2,2,4.5,'2025-06-02','Excellent niveau de cybersécurité'),
(3,3,5,'2025-06-02','IA impressionnante'),
(4,4,4,'2025-06-02','Bonne innovation'),
(5,5,5,'2025-06-02','Robotique avancée'),
(6,6,4.5,'2025-06-02','Communication sécurisée efficace'),
(7,7,4,'2025-06-02','Système anti-drone utile'),
(8,8,5,'2025-06-02','Analyse radar performante'),
(9,9,4.5,'2025-06-02','Très bonne vision nocturne'),
(10,10,5,'2025-06-02','Aide à la décision remarquable');

-- =====================================================
-- COLLABORATION
-- =====================================================

INSERT INTO Collaboration VALUES
(101,1,'Lead Engineer'),
(102,2,'Cybersecurity Expert'),
(103,3,'AI Scientist'),
(104,4,'Recon Specialist'),
(105,5,'Robotics Engineer'),
(106,6,'Network Architect'),
(107,7,'Defense Analyst'),
(108,8,'Data Scientist'),
(109,9,'Optics Engineer'),
(110,10,'Military Strategist');

-- =====================================================
-- EXPEDITEUR
-- =====================================================

INSERT INTO Expediteur VALUES
(1,'Defense Logistics Europe',4.5),
(2,'Military Express',3.8),
(3,'Secure Freight',5.0),
(4,'Tactical Delivery',4.2),
(5,'Global Defense Shipping',6.0),
(6,'Rapid Military Cargo',3.5),
(7,'Strategic Transport',4.8),
(8,'Drone Parcel Systems',2.9),
(9,'Secure Tactical Logistics',5.5),
(10,'Battlefield Supply Chain',6.2);

-- =====================================================
-- CONTREPARTIE
-- =====================================================

INSERT INTO Contrepartie VALUES
(1,1),
(2,2),
(3,3),
(4,4),
(5,5),
(6,6),
(7,7),
(8,8),
(9,9),
(10,10);

-- =====================================================
-- CONTREPARTIE_NUMERIQUE
-- =====================================================

INSERT INTO Contrepartie_numerique VALUES
(1,150,'PDF'),
(2,250,'ZIP'),
(3,500,'PDF'),
(4,300,'ZIP'),
(5,120,'PDF'),
(6,450,'ZIP'),
(7,210,'PDF'),
(8,600,'ZIP'),
(9,180,'PDF'),
(10,700,'ZIP');

-- =====================================================
-- CONTREPARTIE_PHYSIQUE
-- =====================================================

INSERT INTO Contrepartie_physique VALUES
(1,1.5,15.00,1),
(2,2.0,18.00,2),
(3,2.8,22.00,3),
(4,1.2,12.00,4),
(5,3.5,30.00,5),
(6,1.8,16.00,6),
(7,2.4,20.00,7),
(8,0.9,10.00,8),
(9,3.0,25.00,9),
(10,4.2,35.00,10);
