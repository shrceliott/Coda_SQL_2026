# Une proposition d'IA, vérifiée
Je me suis aider de l'ia pour les commentaires et pour verifier si mon code avait des erreurs. J'ai surtout demender des verification. Je me suis aussi aider de l'ia pour le schema mais je ne retrouve pas les prompt


1. **Prompt utilisé** (copié tel quel) :

Comment tu aurais fait le schema.sql(je lui ai donner le cours et les ressource importante)


2. **Proposition reçue** (extrait utile) :

-- =====================================================================
-- CINEMAS DE DIJON
-- Structure complète de la base de données
-- PostgreSQL
-- =====================================================================


-- =====================================================================
-- 1. CINEMAS
-- =====================================================================

CREATE TABLE cinema (
    id_cinema INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nom VARCHAR(150) NOT NULL UNIQUE,
    adresse VARCHAR(255) NOT NULL,
    ville VARCHAR(100) NOT NULL DEFAULT 'Dijon'
);


-- =====================================================================
-- 2. SALLES
-- =====================================================================

CREATE TABLE salle (
    id_salle INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_cinema INTEGER NOT NULL,
    nom VARCHAR(100) NOT NULL,
    capacite INTEGER NOT NULL,

    CONSTRAINT fk_salle_cinema
        FOREIGN KEY (id_cinema)
        REFERENCES cinema(id_cinema)
        ON DELETE RESTRICT,

    CONSTRAINT uq_salle_nom
        UNIQUE (id_cinema, nom),

    CONSTRAINT chk_salle_capacite
        CHECK (capacite > 0)
);


-- =====================================================================
-- 3. FILMS
-- =====================================================================

CREATE TABLE film (
    id_film INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    titre VARCHAR(200) NOT NULL,
    duree_min INTEGER NOT NULL,
    annee_sortie INTEGER NOT NULL,
    synopsis TEXT,
    classification_age SMALLINT NOT NULL DEFAULT 0,

    CONSTRAINT chk_film_duree
        CHECK (duree_min > 0),

    CONSTRAINT chk_film_annee
        CHECK (annee_sortie BETWEEN 1888 AND 2100),

    CONSTRAINT chk_film_age
        CHECK (classification_age IN (0, 6, 10, 12, 16, 18)
    )
);


-- =====================================================================
-- 4. GENRES
-- =====================================================================

CREATE TABLE genre (
    id_genre INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nom VARCHAR(80) NOT NULL UNIQUE
);


-- =====================================================================
-- 5. ASSOCIATION FILMS / GENRES
-- =====================================================================

CREATE TABLE film_genre (
    id_film INTEGER NOT NULL,
    id_genre INTEGER NOT NULL,

    PRIMARY KEY (id_film, id_genre),

    CONSTRAINT fk_film_genre_film
        FOREIGN KEY (id_film)
        REFERENCES film(id_film)
        ON DELETE CASCADE,

    CONSTRAINT fk_film_genre_genre
        FOREIGN KEY (id_genre)
        REFERENCES genre(id_genre)
        ON DELETE RESTRICT
);


-- =====================================================================
-- 6. SEANCES
-- =====================================================================

CREATE TABLE seance (
    id_seance INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_salle INTEGER NOT NULL,
    id_film INTEGER NOT NULL,
    debut TIMESTAMPTZ NOT NULL,
    fin TIMESTAMPTZ NOT NULL,
    prix NUMERIC(8,2) NOT NULL,
    places_vendues INTEGER NOT NULL DEFAULT 0,

    CONSTRAINT fk_seance_salle
        FOREIGN KEY (id_salle)
        REFERENCES salle(id_salle)
        ON DELETE RESTRICT,

    CONSTRAINT fk_seance_film
        FOREIGN KEY (id_film)
        REFERENCES film(id_film)
        ON DELETE RESTRICT,

    CONSTRAINT chk_seance_dates
        CHECK (fin > debut),

    CONSTRAINT chk_seance_prix
        CHECK (prix >= 0),

    CONSTRAINT chk_seance_places
        CHECK (places_vendues >= 0)
);


-- =====================================================================
-- 7. EMPECHER LES SEANCES QUI SE CHEVAUCHENT
-- =====================================================================

CREATE EXTENSION IF NOT EXISTS btree_gist;

ALTER TABLE seance
ADD CONSTRAINT ex_seance_salle_horaire
EXCLUDE USING GIST (
    id_salle WITH =,
    tstzrange(debut, fin, '[)') WITH &&
);


-- =====================================================================
-- 8. PROTEGER LA CAPACITE DES SALLES
-- =====================================================================

CREATE OR REPLACE FUNCTION verifier_capacite_seance()
RETURNS TRIGGER AS $$
DECLARE
    capacite_salle INTEGER;
BEGIN
    SELECT capacite
    INTO capacite_salle
    FROM salle
    WHERE id_salle = NEW.id_salle
    FOR UPDATE;

    IF NEW.places_vendues > capacite_salle THEN
        RAISE EXCEPTION
            'Le nombre de places vendues dépasse la capacité de la salle (%).',
            capacite_salle;
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_verifier_capacite_seance
BEFORE INSERT OR UPDATE OF id_salle, places_vendues
ON seance
FOR EACH ROW
EXECUTE FUNCTION verifier_capacite_seance();


-- =====================================================================
-- 9. INDEX POUR OPTIMISER LES REQUETES
-- =====================================================================

CREATE INDEX idx_salle_cinema
    ON salle(id_cinema);

CREATE INDEX idx_film_genre_genre
    ON film_genre(id_genre);

CREATE INDEX idx_seance_film
    ON seance(id_film);

CREATE INDEX idx_seance_debut
    ON seance(debut);

-- =====================================================================
-- FIN DU SCHEMA
-- =====================================================================

3. **Ce que j'ai vérifié, et comment** (petit jeu de données, contre-exemple,
   calcul à la main...) :

   Pour verifier son code j'ai pris mon cours et chercher si je reconnaisais des notions et celle que je ne connaisais pas j'ai chercher a quelle etait leurs fonction

4. **Ce que j'ai gardé, corrigé ou rejeté, et pourquoi** :

je n'ai pas pris son code car il y avait des notion que nous avons pas vue comme le "TIMESTAMPTZ" qui visiblement serve pour la date avec fuseau horraire, "tstzrange()" qui permet de manipuler les plages horraire


5. **Ce que j'aurais dû préciser dans le prompt** :


j'aurais du presicer les notion que je connaisais