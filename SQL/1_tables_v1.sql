-- ==========================================
-- 1. SUPPRESSION DES TABLES EXISTANTES
-- ==========================================

-- Tables de jointure ou d'héritage spécifique
DROP TABLE IF EXISTS Contrepartie_numerique CASCADE;
DROP TABLE IF EXISTS Contrepartie_physique CASCADE;
DROP TABLE IF EXISTS Contrepartie CASCADE;
DROP TABLE IF EXISTS Soutient CASCADE;

-- Tables liées aux projets et utilisateurs
DROP TABLE IF EXISTS Projet_Tech CASCADE;
DROP TABLE IF EXISTS Projet_Art CASCADE;
DROP TABLE IF EXISTS Projet_Social CASCADE;
DROP TABLE IF EXISTS Contribution CASCADE;
DROP TABLE IF EXISTS Avis CASCADE;
DROP TABLE IF EXISTS Collaboration CASCADE;

-- Tables principales
DROP TABLE IF EXISTS Projet CASCADE;
DROP TABLE IF EXISTS Incubateur CASCADE;
DROP TABLE IF EXISTS Membre CASCADE;
DROP TABLE IF EXISTS Utilisateur CASCADE;
DROP TABLE IF EXISTS Personne CASCADE; -- Nouvelle table !
DROP TABLE IF EXISTS Expediteur CASCADE;
DROP TABLE IF EXISTS ONG CASCADE;

-- ==========================================
-- 2. CRÉATION DES TABLES
-- ==========================================

-- Table mère pour factoriser les données humaines
CREATE TABLE Personne (
    id_personne INT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100),
    dateNaissance DATE
);

-- Hérite de Personne
CREATE TABLE Utilisateur (
    id_personne INT PRIMARY KEY REFERENCES Personne(id_personne) ON DELETE CASCADE,
    pseudo VARCHAR(50) UNIQUE NOT NULL,
    mail VARCHAR(255) CHECK (mail LIKE '%@%.%')
);

-- Hérite de Personne
CREATE TABLE Membre (
    id_personne INT PRIMARY KEY REFERENCES Personne(id_personne) ON DELETE CASCADE,
    pays VARCHAR(100)
);

CREATE TABLE Incubateur (
    id_incubateur INT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    anneeCreation INT,
    budgetAccompagnement NUMERIC(15, 2)
);

CREATE TABLE Projet (
    id_projet INT PRIMARY KEY,
    titre VARCHAR(200) NOT NULL,
    description TEXT,
    objectifFinancier NUMERIC(15, 2),
    dateLancement DATE,
    id_incubateur INT REFERENCES Incubateur(id_incubateur) ON DELETE CASCADE
);

-- Héritages de Projet
CREATE TABLE Projet_Tech (
    id_projet INT PRIMARY KEY REFERENCES Projet(id_projet) ON DELETE CASCADE,
    typeInnovation VARCHAR(100) NOT NULL
);

CREATE TABLE Projet_Art (
    id_projet INT PRIMARY KEY REFERENCES Projet(id_projet) ON DELETE CASCADE,
    mediumPrincipal VARCHAR(100) NOT NULL
);

CREATE TABLE Projet_Social (
    id_projet INT PRIMARY KEY REFERENCES Projet(id_projet) ON DELETE CASCADE,
    region VARCHAR(100) NOT NULL
);

CREATE TABLE ONG (
    numEnregistrement VARCHAR(50) PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    pays VARCHAR(100)
);

CREATE TABLE Soutient (
    id_projet INT REFERENCES Projet_Social(id_projet) ON DELETE CASCADE,
    numEnregistrement VARCHAR(50) REFERENCES ONG(numEnregistrement) ON DELETE CASCADE,
    PRIMARY KEY (id_projet, numEnregistrement)
);

CREATE TABLE Contribution (
    id_contribution INT PRIMARY KEY,
    id_personne INT REFERENCES Utilisateur(id_personne) ON DELETE CASCADE,
    id_projet INT REFERENCES Projet(id_projet) ON DELETE CASCADE,
    date_heure TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    montant NUMERIC(15, 2) NOT NULL CHECK (montant > 0)
);

CREATE TABLE Avis (
    id_personne INT REFERENCES Utilisateur(id_personne) ON DELETE CASCADE,
    id_projet INT REFERENCES Projet(id_projet) ON DELETE CASCADE,
    note NUMERIC(2, 1) CHECK (note >= 1 AND note <= 5), 
    date DATE DEFAULT CURRENT_DATE,
    commentaire TEXT,
    PRIMARY KEY (id_personne, id_projet)
);

CREATE TABLE Collaboration (
    id_personne INT REFERENCES Membre(id_personne) ON DELETE CASCADE,
    id_projet INT REFERENCES Projet(id_projet) ON DELETE CASCADE,
    role VARCHAR(100),
    PRIMARY KEY (id_personne, id_projet)
);

CREATE TABLE Expediteur (
    id_expediteur INT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    delaisLivraisonMoyen NUMERIC(5, 1)
);

-- La table mère des contreparties
CREATE TABLE Contrepartie (
    id_contrepartie INT PRIMARY KEY,
    id_contribution INT UNIQUE NOT NULL REFERENCES Contribution(id_contribution) ON DELETE CASCADE
);

-- Héritages de Contrepartie
CREATE TABLE Contrepartie_numerique (
    id_contrepartie INT PRIMARY KEY REFERENCES Contrepartie(id_contrepartie) ON DELETE CASCADE,
    taille NUMERIC(10, 2),
    format VARCHAR(20)
);

CREATE TABLE Contrepartie_physique (
    id_contrepartie INT PRIMARY KEY REFERENCES Contrepartie(id_contrepartie) ON DELETE CASCADE,
    poidsEstime NUMERIC(10, 2),
    fraisLivraison NUMERIC(10, 2),
    id_expediteur INT NOT NULL REFERENCES Expediteur(id_expediteur) ON DELETE CASCADE
);

