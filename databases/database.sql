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
    libelle VARCHAR(50),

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

INSERT INTO status(libelle) VALUES
("Demande Creer"),
("Devis Etude Creer"),
("Devis Etude Refuser"),
("Devis forage Creer");

CREATE TABLE status_demande(
    id INT AUTO_INCREMENT PRIMARY KEY,
    demande_id INT,
    status_id INT,
    date DATETIME,
    observation VARCHAR(200),
    duree DECIMAL(10, 2),

    FOREIGN KEY (demande_id) REFERENCES demande(id),
    FOREIGN KEY (status_id) REFERENCES status(id)
);

CREATE TABLE type(
    id INT AUTO_INCREMENT PRIMARY KEY,
    libelle VARCHAR(50)
);

CREATE TABLE devis(
    id INT AUTO_INCREMENT PRIMARY KEY,
    type_id INT,
    demande_id INT,
    description VARCHAR(120),

    FOREIGN KEY (type_id) REFERENCES type(id),
    FOREIGN KEY (demande_id) REFERENCES demande(id)
);

CREATE TABLE devis_detail(
    id INT AUTO_INCREMENT PRIMARY KEY,
    devis_id INT,
    libelle VARCHAR(100),
    quantite DECIMAL(10,2),
    prix_unitaire DECIMAL(10,2),

    FOREIGN KEY (devis_id) REFERENCES devis(id)
);

CREATE TABLE parametre(
    id INT AUTO_INCREMENT PRIMARY KEY,
    idStatus1 INT,
    idStatus2 INT,
    duree DECIMAL(10, 2),
    alerte VARCHAR(100),

    FOREIGN KEY (idStatus1) REFERENCES status(id),
    FOREIGN KEY (idStatus2) REFERENCES status(id)
);

INSERT INTO type(libelle) VALUES ("Etude"),("Faurrage");

INSERT INTO region (libelle) VALUES
('Analamanga'),
('Vakinankaratra'),
('Atsinanana');

INSERT INTO district (region_id, libelle) VALUES
(1, 'Antananarivo Renivohitra'),
(1, 'Antananarivo Avaradrano'),
(2, 'Antsirabe I'),
(2, 'Antsirabe II'),
(3, 'Toamasina I');

INSERT INTO commune (district_id, libelle) VALUES
(1, 'Commune Urbaine Antananarivo'),
(1, 'Analakely'),
(2, 'Sabotsy Namehana'),
(3, 'Antsirabe Centre'),
(4, 'Betafo'),
(5, 'Toamasina Ville');

INSERT INTO client(nom, prenom, adresse) VALUES
('Rakoto', 'Jean', 'Lot II A 45 Antananarivo'),
('Rabe', 'Hery', 'Mahazoarivo Antananarivo'),
('Randria', 'Sarah', 'Antsirabe Centre'),
('Rasoa', 'Mickael', 'Toamasina Ville'),
('Rakotomalala', 'Fanja', 'Sabotsy Namehana'),
('Andriamihaja', 'Lucas', 'Betafo'),
('Razafindrakoto', 'Aina', 'Analakely'),
('Raveloson', 'Tiana', 'Ambohimanarina'),
('Raharison', 'Mamy', 'Ivato'),
('Ramanantsoa', 'Nina', 'Toamasina');

INSERT INTO demande(client_id, commune_id, lieu, reference) VALUES
(1, 1, 'Terrain Ambohipo', 'DMD-2026-001'),
(2, 2, 'Lot Analakely', 'DMD-2026-002'),
(3, 4, 'Terrain Antsirabe Centre', 'DMD-2026-003'),
(4, 5, 'Port Toamasina', 'DMD-2026-004'),
(5, 3, 'Sabotsy Namehana Est', 'DMD-2026-005'),
(6, 5, 'Betafo Ouest', 'DMD-2026-006'),
(7, 2, 'Analakely Nord', 'DMD-2026-007'),
(8, 1, 'Ambohimanarina', 'DMD-2026-008'),
(9, 3, 'Ivato Aeroport', 'DMD-2026-009'),
(10, 5, 'Toamasina II', 'DMD-2026-010');

-- DEMANDE 1
INSERT INTO status_demande(demande_id, status_id, date, observation, duree) VALUES
(1, 1, '2026-05-01 08:30:00', 'Demande cree par le client', 0),
(1, 2, '2026-05-02 10:15:00', 'Devis etude en preparation', 465),
(1, 4, '2026-05-05 09:45:00', 'Devis forage valide', 915);

-- DEMANDE 2
INSERT INTO status_demande(demande_id, status_id, date, observation, duree) VALUES
(2, 1, '2026-05-03 09:00:00', 'Nouvelle demande', 0),
(2, 2, '2026-05-03 14:20:00', 'Etude lancee', 320),
(2, 3, '2026-05-04 11:00:00', 'Devis refuse par le client', 300);

-- DEMANDE 3
INSERT INTO status_demande(demande_id, status_id, date, observation, duree) VALUES
(3, 1, '2026-05-04 08:10:00', 'Demande initiale', 0),
(3, 2, '2026-05-06 13:45:00', 'Etude technique effectuee', 1260);

-- DEMANDE 4
INSERT INTO status_demande(demande_id, status_id, date, observation, duree) VALUES
(4, 1, '2026-05-07 10:30:00', 'Demande forage portuaire', 0);

-- DEMANDE 5
INSERT INTO status_demande(demande_id, status_id, date, observation, duree) VALUES
(5, 1, '2026-05-08 08:00:00', 'Creation demande', 0),
(5, 2, '2026-05-08 15:00:00', 'Etude en attente validation', 420);

-- DEMANDE 6
INSERT INTO status_demande(demande_id, status_id, date, observation, duree) VALUES
(6, 1, '2026-05-10 09:10:00', 'Nouvelle demande forage', 0);

-- DEMANDE 7
INSERT INTO status_demande(demande_id, status_id, date, observation, duree) VALUES
(7, 1, '2026-05-11 08:45:00', 'Demande ouverte', 0),
(7, 2, '2026-05-12 10:20:00', 'Etude geologique terminee', 575),
(7, 4, '2026-05-13 14:00:00', 'Forage autorise', 680);

-- DEMANDE 8
INSERT INTO status_demande(demande_id, status_id, date, observation, duree) VALUES
(8, 1, '2026-05-14 11:00:00', 'Demande client', 0);

-- DEMANDE 9
INSERT INTO status_demande(demande_id, status_id, date, observation, duree) VALUES
(9, 1, '2026-05-15 09:00:00', 'Creation dossier', 0),
(9, 2, '2026-05-16 13:30:00', 'Analyse terrain', 510);

-- DEMANDE 10
INSERT INTO status_demande(demande_id, status_id, date, observation, duree) VALUES
(10, 1, '2026-05-17 08:15:00', 'Nouvelle demande forage', 0);

-- =========================================
-- DEVIS
-- =========================================
INSERT INTO devis(type_id, demande_id, description) VALUES
(1, 1, 'Devis etude terrain Ambohipo'),
(2, 1, 'Devis forage Ambohipo'),
(1, 2, 'Etude Analakely'),
(1, 3, 'Etude geologique Antsirabe'),
(2, 4, 'Forage port Toamasina'),
(1, 5, 'Etude Sabotsy Namehana'),
(2, 7, 'Forage Analakely Nord'),
(1, 9, 'Etude Ivato');

-- =========================================
-- DETAILS DEVIS
-- =========================================

-- DEVIS 1
INSERT INTO devis_detail(devis_id, libelle, quantite, prix_unitaire) VALUES
(1, 'Analyse du sol', 1, 150000),
(1, 'Deplacement equipe', 2, 50000),
(1, 'Rapport technique', 1, 100000);

-- DEVIS 2
INSERT INTO devis_detail(devis_id, libelle, quantite, prix_unitaire) VALUES
(2, 'Forage 50m', 50, 80000),
(2, 'Installation pompe', 1, 450000),
(2, 'Main d oeuvre', 5, 120000);

-- DEVIS 3
INSERT INTO devis_detail(devis_id, libelle, quantite, prix_unitaire) VALUES
(3, 'Etude hydrologique', 1, 180000),
(3, 'Transport materiel', 1, 70000);

-- DEVIS 4
INSERT INTO devis_detail(devis_id, libelle, quantite, prix_unitaire) VALUES
(4, 'Inspection terrain', 1, 160000),
(4, 'Rapport geologique', 1, 130000);

-- DEVIS 5
INSERT INTO devis_detail(devis_id, libelle, quantite, prix_unitaire) VALUES
(5, 'Forage industriel', 80, 95000),
(5, 'Pompe industrielle', 2, 600000);

-- DEVIS 6
INSERT INTO devis_detail(devis_id, libelle, quantite, prix_unitaire) VALUES
(6, 'Etude topographique', 1, 140000);

-- DEVIS 7
INSERT INTO devis_detail(devis_id, libelle, quantite, prix_unitaire) VALUES
(7, 'Forage 70m', 70, 85000),
(7, 'Tuyauterie', 15, 35000);

-- DEVIS 8
INSERT INTO devis_detail(devis_id, libelle, quantite, prix_unitaire) VALUES
(8, 'Analyse hydrique', 1, 170000),
(8, 'Expertise technique', 1, 90000);

-- =========================================
-- PARAMETRES D'ALERTE
-- =========================================
INSERT INTO parametre(idStatus1, idStatus2, duree, alerte) VALUES
(1, 2, 480, 'Attention : plus de 8h entre creation demande et devis etude'),
(2, 4, 960, 'Attention : forage non valide apres 2 jours'),
(2, 3, 720, 'Refus du devis apres delai critique'),
(1, 4, 1440, 'Forage trop long apres creation demande');