

-- Création de la base de données
CREATE DATABASE IF NOT EXISTS bibliotheque
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE bibliotheque;

-- Table auteur
CREATE TABLE auteur (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL
) ENGINE=InnoDB;

-- Table ouvrage
CREATE TABLE ouvrage (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titre VARCHAR(200) NOT NULL,
    disponible BOOLEAN NOT NULL DEFAULT TRUE,
    auteur_id INT NOT NULL,
    CONSTRAINT fk_ouvrage_auteur
        FOREIGN KEY (auteur_id)
        REFERENCES auteur(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Table abonne
CREATE TABLE abonne (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;

-- Table emprunt
CREATE TABLE emprunt (
    id INT AUTO_INCREMENT PRIMARY KEY,
    date_debut DATE NOT NULL,
    date_fin DATE NULL,
    abonne_id INT NOT NULL,
    ouvrage_id INT NOT NULL,
    CONSTRAINT fk_emprunt_abonne
        FOREIGN KEY (abonne_id)
        REFERENCES abonne(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT fk_emprunt_ouvrage
        FOREIGN KEY (ouvrage_id)
        REFERENCES ouvrage(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT chk_dates CHECK (date_fin IS NULL OR date_fin >= date_debut)
) ENGINE=InnoDB;

-- Index
ALTER TABLE ouvrage ADD INDEX (disponible);
ALTER TABLE emprunt ADD INDEX (date_fin);