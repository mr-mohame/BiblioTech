CREATE TABLE adherents (
    id INTEGER PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    telephone VARCHAR(100),
    date_inscription DATE,
    statut VARCHAR(100)
);

CREATE TABLE ouvrages (
    id INTEGER PRIMARY KEY,
    titre VARCHAR(100),
    auteur VARCHAR(100),
    isbn VARCHAR(100) UNIQUE,
    annee_publication SMALLINT,
    nomber_exemplaires INTEGER CHECK (nomber_exemplaires >= 10)
);

CREATE TABLE categories(
    id INTEGER PRIMARY KEY,
    libelle VARCHAR(100),
    description TEXT
);

CREATE TABLE prets (
    id INTEGER PRIMARY KEY,
    data_sortie DATE,
    date_retour_prevue DATE,
    date_retour_reelle DATE,
    id_adherents INTEGER REFERENCES adherents(id) ON DELETE RESTRICT,
    id_ouvrage INTEGER REFERENCES ouvrages(id)
);


CREATE TABLE ouvrage_categorie(
    id_ouvrage INTEGER,
    id_categorie INTEGER,
    PRIMARY KEY (id_ouvrage, id_categorie),
    FOREIGN KEY (id_ouvrage) REFERENCES ouvrages(id),
    FOREIGN KEY (id_categorie) REFERENCES categories(id)
);