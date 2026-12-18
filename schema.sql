
-- 1. CINEMAS

CREATE TABLE cinema (
    id_cinema integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nom text NOT NULL UNIQUE,
    adresse text NOT NULL
);

-- 2. SALLES

CREATE TABLE salle (
    id_salle integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_cinema integer NOT NULL REFERENCES cinema(id_cinema),
    nom text NOT NULL,
    capacite integer NOT NULL CHECK (capacite > 0),
    UNIQUE (id_cinema, nom)
);



-- 3. FILMS

CREATE TABLE film (
    id_film integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    titre text NOT NULL UNIQUE,
    genre text NOT NULL,
    duree_min integer NOT NULL CHECK (duree_min > 0),
    annee_sortie integer NOT NULL CHECK (annee_sortie > 0)
);

-- 4. SEANCES

CREATE TABLE seance (
    id_seance integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_salle integer NOT NULL REFERENCES salle(id_salle),
    id_film integer NOT NULL REFERENCES film(id_film),
    debut timestamp NOT NULL,
    prix numeric,
    CHECK (prix > 0),
    places_vendues integer NOT NULL 
    CHECK (places_vendues >= 0),
    UNIQUE (id_salle, debut)
);

-- 5. VUE V_CINEMA

CREATE VIEW v_cinema AS
SELECT nom AS cinema
FROM cinema;

-- 6. VUE V_FILM


CREATE VIEW v_film AS
SELECT titre AS film, genre, duree_min
FROM film;

-- 7. VUE V_SEANCE

CREATE VIEW v_seance AS
SELECT
    c.nom AS cinema,
    s.nom AS salle,
    f.titre AS film,
    se.debut,
    s.capacite,
    se.places_vendues,
    se.prix
FROM seance se
JOIN salle s ON se.id_salle = s.id_salle
JOIN cinema c ON s.id_cinema = c.id_cinema
JOIN film f ON se.id_film = f.id_film;
