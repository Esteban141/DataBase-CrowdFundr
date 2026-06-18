-- DROP TABLE IF EXIST

-- Tables de jointure ou d'héritage spécifique
DROP TABLE IF EXISTS Contrepartie_numerique;
DROP TABLE IF EXISTS Contrepartie_physique;
DROP TABLE IF EXISTS Contrepartie;
DROP TABLE IF EXISTS Soutient;

-- Tables liées aux projets et utilisateurs
DROP TABLE IF EXISTS Projet_Tech;
DROP TABLE IF EXISTS Projet_Art;
DROP TABLE IF EXISTS Projet_Social;
DROP TABLE IF EXISTS Contribution;
DROP TABLE IF EXISTS Avis;
DROP TABLE IF EXISTS Collaboration;

-- Tables principales
DROP TABLE IF EXISTS Projet;
DROP TABLE IF EXISTS Incubateur;
DROP TABLE IF EXISTS Membre;
DROP TABLE IF EXISTS Utilisateur;
DROP TABLE IF EXISTS Expediteur;
DROP TABLE IF EXISTS ONG;

-- CREATE TABLE DE NOTRE BD

CREATE TABLE Utilisateur (
    id_personne SERIAL PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    dateNaissance DATE,
    pseudo VARCHAR(50) UNIQUE NOT NULL,
    mail VARCHAR(255) CHECK (mail LIKE '%@%.%')
);

CREATE TABLE Membre (
    id_personne SERIAL PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    dateNaissance DATE,
    prenom VARCHAR(100),
    pays VARCHAR(100)
);

CREATE TABLE Incubateur (
    id_incubateur SERIAL PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    anneeCreation INT,
    budgetAccompagnement NUMERIC(15, 2)
);

CREATE TABLE Projet (
    id_projet SERIAL PRIMARY KEY,
    titre VARCHAR(200) NOT NULL,
    description TEXT,
    objectifFinancier NUMERIC(15, 2),
    dateLancement DATE,
    id_incubateur INT REFERENCES Incubateur(id_incubateur) ON DELETE CASCADE
);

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
    id_contribution SERIAL PRIMARY KEY,
    id_personne INT REFERENCES Utilisateur(id_personne) ON DELETE CASCADE,
    id_projet INT REFERENCES Projet(id_projet) ON DELETE CASCADE,
    date_heure TIMESTAMP NOT NULL,
    montant NUMERIC(15, 2) NOT NULL CHECK (montant > 0)
);

CREATE TABLE Avis (
    id_personne INT REFERENCES Utilisateur(id_personne) ON DELETE CASCADE,
    id_projet INT REFERENCES Projet(id_projet) ON DELETE CASCADE,
    note FLOAT CHECK (note >= 1 AND note <= 5),
    date DATE,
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
    id_expediteur SERIAL PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    delaisLivraisonMoyen NUMERIC(5, 1)
);

CREATE TABLE Contrepartie (
    id_contrepartie SERIAL PRIMARY KEY,
    id_contribution INT UNIQUE NOT NULL REFERENCES Contribution(id_contribution) ON DELETE CASCADE
);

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