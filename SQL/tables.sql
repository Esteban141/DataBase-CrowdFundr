-- =============================================
-- CRÉATION DES TABLES
-- =============================================

-- Personnes (abstraite, séparée en deux tables)
CREATE TABLE Utilisateur (
    id_personne     INT             PRIMARY KEY,
    nom             VARCHAR(100)    NOT NULL,
    dateNaissance   DATE            NOT NULL,
    pseudo          VARCHAR(50)     UNIQUE NOT NULL,
    mail            VARCHAR(150)    NOT NULL CHECK (mail LIKE '%@%.%')
);

CREATE TABLE Membre (
    id_personne     INT             PRIMARY KEY,
    nom             VARCHAR(100)    NOT NULL,
    dateNaissance   DATE            NOT NULL,
    prenom          VARCHAR(100)    NOT NULL,
    pays            VARCHAR(100)    NOT NULL
);

-- Contrainte d'exclusivité Utilisateur / Membre (héritage exclusif)
-- Non imposable nativement en SQL standard ; à gérer via trigger ou applicativement.

-- =============================================

CREATE TABLE Incubateur (
    id_incubateur           INT             PRIMARY KEY,
    nom                     VARCHAR(150)    NOT NULL,
    anneeCreation           INT             NOT NULL,
    budgetAccompagnement    NUMERIC(15,2)   NOT NULL
);

CREATE TABLE Projet (
    id_projet           INT             PRIMARY KEY,
    titre               VARCHAR(200)    NOT NULL,
    description         TEXT,
    objectifFinancier   NUMERIC(15,2)   NOT NULL,
    dateLancement       DATE            NOT NULL,
    id_incubateur       INT             REFERENCES Incubateur(id_incubateur)
);

-- Sous-types de Projet (héritage exclusif, couverture totale)
CREATE TABLE Projet_Tech (
    id_projet       INT             PRIMARY KEY REFERENCES Projet(id_projet) ON DELETE CASCADE,
    typeInnovation  VARCHAR(100)    NOT NULL
);

CREATE TABLE Projet_Art (
    id_projet           INT             PRIMARY KEY REFERENCES Projet(id_projet) ON DELETE CASCADE,
    mediumPrincipal     VARCHAR(100)    NOT NULL
);

CREATE TABLE Projet_Social (
    id_projet   INT             PRIMARY KEY REFERENCES Projet(id_projet) ON DELETE CASCADE,
    region      VARCHAR(100)    NOT NULL
);

-- =============================================

CREATE TABLE ONG (
    numEnregistrement   VARCHAR(50)     PRIMARY KEY,
    nom                 VARCHAR(150)    NOT NULL,
    pays                VARCHAR(100)    NOT NULL
);

CREATE TABLE Soutient (
    id_projet           INT             NOT NULL REFERENCES Projet_Social(id_projet),
    numEnregistrement   VARCHAR(50)     NOT NULL REFERENCES ONG(numEnregistrement),
    PRIMARY KEY (id_projet, numEnregistrement)
);

-- =============================================

CREATE TABLE Contribution (
    id_contribution INT             PRIMARY KEY,
    id_personne     INT             NOT NULL REFERENCES Utilisateur(id_personne),
    id_projet       INT             NOT NULL REFERENCES Projet(id_projet),
    date_heure      TIMESTAMP       NOT NULL,
    montant         NUMERIC(12,2)   NOT NULL
);

CREATE TABLE Avis (
    id_personne     INT             NOT NULL REFERENCES Utilisateur(id_personne),
    id_projet       INT             NOT NULL REFERENCES Projet(id_projet),
    note            FLOAT           NOT NULL CHECK (note >= 1 AND note <= 5),
    date            DATE            NOT NULL,
    commentaire     TEXT,
    PRIMARY KEY (id_personne, id_projet)
    -- Contrainte d'inclusion {I} : (id_personne, id_projet) doit exister dans Contribution
    -- À enforcer via trigger (non exprimable directement en SQL standard)
);

CREATE TABLE Collaboration (
    id_personne     INT             NOT NULL REFERENCES Membre(id_personne),
    id_projet       INT             NOT NULL REFERENCES Projet(id_projet),
    role            VARCHAR(100)    NOT NULL,
    PRIMARY KEY (id_personne, id_projet)
);

-- =============================================

CREATE TABLE Expediteur (
    id_expediteur           INT             PRIMARY KEY,
    nom                     VARCHAR(150)    NOT NULL,
    delaisLivraisonMoyen    NUMERIC(5,2)    NOT NULL
);

CREATE TABLE Contrepartie (
    id_contrepartie INT PRIMARY KEY,
    id_contribution INT UNIQUE NOT NULL REFERENCES Contribution(id_contribution)
);

-- Sous-types de Contrepartie (héritage exclusif, couverture totale)
CREATE TABLE Contrepartie_numerique (
    id_contrepartie INT             PRIMARY KEY REFERENCES Contrepartie(id_contrepartie) ON DELETE CASCADE,
    taille          NUMERIC(10,2)   NOT NULL,
    format          VARCHAR(50)     NOT NULL
);

CREATE TABLE Contrepartie_physique (
    id_contrepartie INT             PRIMARY KEY REFERENCES Contrepartie(id_contrepartie) ON DELETE CASCADE,
    poidsEstime     NUMERIC(10,2)   NOT NULL,
    fraisLivraison  NUMERIC(10,2)   NOT NULL,
    id_expediteur   INT             NOT NULL REFERENCES Expediteur(id_expediteur)
);