
-- =====================================================================
-- Cinémas de Dijon - contre-exemples
-- =====================================================================

-- @refuse prix négatif
INSERT INTO seance (id_salle, id_film, debut, prix, places_vendues)
VALUES (1, 1, '2024-01-01 20:00:00', -10.0, 50);

-- @refuse nombre de places vendues négatif
INSERT INTO seance (id_salle, id_film, debut, prix, places_vendues)
VALUES (1, 1, '2024-01-02 20:00:00', 8.50, -1);

-- @refuse capacité de salle nulle
INSERT INTO salle (id_cinema, nom, capacite)
VALUES (1, 'Salle test invalide', 0);

-- @refuse durée de film nulle
INSERT INTO film (titre, genre, duree_min, annee_sortie)
VALUES ('Film test invalide', 'Drame', 0, 2024);

-- @refuse année de sortie nulle
INSERT INTO film (titre, genre, duree_min, annee_sortie)
VALUES ('Film test année invalide', 'Drame', 100, 0);

-- @refuse cinéma inexistant
INSERT INTO salle (id_cinema, nom, capacite)
VALUES (99, 'Salle test FK', 100);

-- @refuse nom de cinéma en double
INSERT INTO cinema (nom, adresse)
VALUES ('Pathé Dijon', 'Adresse test');

-- @accepte séance à prix inconnu
INSERT INTO seance (id_salle, id_film, debut, prix, places_vendues)
VALUES (1, 1, '2024-01-03 20:00:00', NULL, 50);

-- @accepte séance sans place vendue
INSERT INTO seance (id_salle, id_film, debut, prix, places_vendues)
VALUES (1, 1, '2024-01-04 20:00:00', 8.50, 0);

-- @accepte salle avec capacité positive
INSERT INTO salle (id_cinema, nom, capacite)
VALUES (1, 'Salle test valide', 50);

-- @accepte film avec durée et année positives
INSERT INTO film (titre, genre, duree_min, annee_sortie)
VALUES ('Film test valide', 'Comédie', 90, 2024);
