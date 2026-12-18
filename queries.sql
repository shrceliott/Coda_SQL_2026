-- =====================================================================
-- Cinémas de Dijon - requêtes
-- Une seule requête SELECT après chaque marqueur « -- Qn ». Ne changez
-- ni les marqueurs ni les noms de colonnes demandés.
-- Semaine de référence : du lundi 11 au dimanche 17 janvier 2027.
-- =====================================================================

-- Q1 Séances de la semaine et prix

SELECT c.cinema AS cinema,
       COUNT(s.debut) AS nb_seances,
       ROUND(AVG(s.prix), 2) AS prix_moyen
FROM v_cinema c
LEFT JOIN v_seance s
    ON s.cinema = c.cinema
    AND s.debut >= '2027-01-11'
    AND s.debut < '2027-01-18'
GROUP BY c.cinema
ORDER BY c.cinema;


-- Q2 Séance la moins remplie

SELECT cinema, salle, film, debut,
       ROUND(places_vendues * 100.0 / capacite, 2) AS taux_remplissage
FROM v_seance
WHERE places_vendues * 100.0 / capacite = (
    SELECT MIN(places_vendues * 100.0 / capacite)
    FROM v_seance
)
ORDER BY cinema, salle;

-- Q3 Films projetés dans 3 cinémas

SELECT film,
       COUNT(DISTINCT cinema) AS nb_cinemas
FROM v_seance
GROUP BY film
HAVING COUNT(DISTINCT cinema) >= 3
ORDER BY film;

-- Q4 Films sans aucune séance

SELECT film
FROM v_film
WHERE NOT EXISTS (
    SELECT film
    FROM v_seance
    WHERE v_seance.film = v_film.film
      AND debut >= '2027-01-11'
      AND debut < '2027-01-18'
      AND prix < 7
)
ORDER BY film;
-- Q5 Top 3 des films par places vendues

SELECT film,
       SUM(places_vendues) AS places_vendues
FROM v_seance
GROUP BY film
ORDER BY places_vendues DESC
FETCH FIRST 3 ROWS WITH TIES;
