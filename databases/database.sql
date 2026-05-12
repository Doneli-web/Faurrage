CREATE DATABASE Faurrage;

USE Faurrage;

CREATE TABLE region(
    id INT AUTO_INCREMENT PRIMARY KEY,
    libelle VARCHAR(50)
);

CREATE TABLE district(
    id INT AUTO_INCREMENT PRIMARY KEY,
    region_id INT,
    libelle VARCHAR(50),

    FOREIGN KEY (region_id) REFERENCES region(id)
);

CREATE TABLE commune(
    id INT AUTO_INCREMENT PRIMARY KEY,
    district_id INT,
    labelle VARCHAR(50),

    FOREIGN KEY (district_id) REFERENCES district(id)
);

CREATE TABLE client(
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50),
    prenom VARCHAR(50),
    adresse VARCHAR(50)
);

CREATE TABLE demande(
    id INT AUTO_INCREMENT PRIMARY KEY,
    client_id INT,
    commune_id INT,
    lieu VARCHAR(100),
    reference VARCHAR(100) UNIQUE,

    FOREIGN KEY (client_id) REFERENCES client(id),
    FOREIGN KEY (commune_id) REFERENCES commune(id)
);

CREATE TABLE status(
    id INT AUTO_INCREMENT PRIMARY KEY,
    libelle VARCHAR(100)
);

CREATE TABLE status_demande(
    id INT AUTO_INCREMENT PRIMARY KEY,
    demande_id INT,
    status_id INT,
    date_status DATETIME,

    FOREIGN KEY (demande_id) REFERENCES demande(id),
    FOREIGN KEY (status_id) REFERENCES status(id)
);

CREATE TABLE devis(
    id INT AUTO_INCREMENT PRIMARY KEY,
    demande_id INT,
    description VARCHAR(120),
    quantite DECIMAL(10, 2),
    unite VARCHAR(50),
    prix_unitaire DECIMAL(10, 2),
    montant DECIMAL(10, 2)
);
