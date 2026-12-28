-- Lab 5 : base bibliotheque (PostgreSQL)
DROP TABLE IF EXISTS EMPRUNT, MEMBRE, AUTEUR_OUVRAGE, OUVRAGE, AUTEUR;

CREATE TABLE AUTEUR (id INT PRIMARY KEY, nom VARCHAR(100));
CREATE TABLE OUVRAGE (id INT PRIMARY KEY, titre VARCHAR(200), disponible BOOLEAN,
                      annee_publication INT, categorie VARCHAR(50));
CREATE TABLE AUTEUR_OUVRAGE (id_auteur INT REFERENCES AUTEUR(id),
                             id_ouvrage INT REFERENCES OUVRAGE(id),
                             PRIMARY KEY (id_auteur, id_ouvrage));
CREATE TABLE MEMBRE (id INT PRIMARY KEY, nom VARCHAR(100), date_inscription DATE);
CREATE TABLE EMPRUNT (id INT PRIMARY KEY, id_membre INT REFERENCES MEMBRE(id),
                      id_ouvrage INT REFERENCES OUVRAGE(id),
                      date_emprunt DATE, date_retour DATE);

INSERT INTO AUTEUR VALUES
(1, 'Victor Hugo'),
(2, 'Jules Verne'),
(3, 'Albert Camus'),
(4, 'Emile Zola'),
(5, 'Agatha Christie'),
(6, 'Isaac Asimov'),
(7, 'Ahmed Sefrioui'),
(8, 'Tahar Ben Jelloun');

INSERT INTO OUVRAGE VALUES
(1, 'Les Misérables', TRUE, 1862, 'Roman'),
(2, 'Le Tour du monde en 80 jours', FALSE, 1873, 'Aventure'),
(3, 'Notre-Dame de Paris', TRUE, 1831, 'Roman'),
(4, 'Les Contemplations', TRUE, 1856, 'Poésie'),
(5, 'Vingt mille lieues sous les mers', FALSE, 1870, 'Science-Fiction'),
(6, 'Voyage au centre de la Terre', TRUE, 1864, 'Science-Fiction'),
(7, 'Michel Strogoff', TRUE, 1876, 'Aventure'),
(8, 'L''Etranger', TRUE, 1942, 'Roman'),
(9, 'La Peste', FALSE, 1947, 'Roman'),
(10, 'La Chute', TRUE, 1956, 'Roman'),
(11, 'Germinal', TRUE, 1885, 'Roman'),
(12, 'L''Assommoir', TRUE, 1877, 'Roman'),
(13, 'Nana', TRUE, 1880, 'Roman'),
(14, 'Le Crime de l''Orient-Express', FALSE, 1934, 'Policier'),
(15, 'Mort sur le Nil', TRUE, 1937, 'Policier'),
(16, 'ABC contre Poirot', TRUE, 1936, 'Policier'),
(17, 'Fondation', FALSE, 1951, 'Science-Fiction'),
(18, 'Les Robots', TRUE, 1950, 'Science-Fiction'),
(19, 'La Boîte à merveilles', TRUE, 1954, 'Roman'),
(20, 'La Nuit sacrée', TRUE, 1987, 'Roman'),
(21, 'L’Enfant de sable', TRUE, 1985, 'Roman'),
(22, 'Quatrevingt-treize', TRUE, 1874, 'Roman');

INSERT INTO AUTEUR_OUVRAGE VALUES
(1, 1),
(2, 2),
(1, 3),
(1, 4),
(2, 5),
(2, 6),
(2, 7),
(3, 8),
(3, 9),
(3, 10),
(4, 11),
(4, 12),
(4, 13),
(5, 14),
(5, 15),
(5, 16),
(6, 17),
(6, 18),
(7, 19),
(8, 20),
(8, 21),
(1, 22);

INSERT INTO MEMBRE VALUES
(1, 'Amina', '2022-01-10'),
(2, 'Youssef', '2022-02-10'),
(3, 'Sara', '2022-03-10'),
(4, 'Omar', '2022-04-10'),
(5, 'Khadija', '2022-05-10'),
(6, 'Mehdi', '2022-06-10'),
(7, 'Salma', '2022-07-10'),
(8, 'Hamza', '2022-08-10'),
(9, 'Nadia', '2022-09-10'),
(10, 'Karim', '2022-10-10'),
(11, 'Imad', '2022-11-10'),
(12, 'Hiba', '2022-12-10');

INSERT INTO EMPRUNT VALUES
(1, 5, 16, '2023-12-20', '2024-01-17'),
(2, 4, 18, '2023-05-08', NULL),
(3, 1, 6, '2023-05-07', '2023-05-24'),
(4, 4, 1, '2023-04-21', '2023-05-09'),
(5, 9, 16, '2023-03-23', '2023-04-21'),
(6, 1, 12, '2023-03-06', NULL),
(7, 8, 3, '2023-04-21', '2023-05-01'),
(8, 2, 21, '2023-10-04', '2023-10-30'),
(9, 1, 22, '2023-04-11', '2023-04-28'),
(10, 3, 2, '2023-03-16', NULL),
(11, 2, 12, '2023-01-02', '2023-01-26'),
(12, 2, 4, '2023-06-06', '2023-06-26'),
(13, 1, 9, '2023-04-01', '2023-04-07'),
(14, 10, 21, '2023-07-03', NULL),
(15, 7, 6, '2023-10-24', '2023-10-29'),
(16, 6, 13, '2023-04-11', '2023-04-19'),
(17, 10, 21, '2023-06-26', '2023-07-17'),
(18, 4, 17, '2023-02-25', '2023-03-20'),
(19, 7, 19, '2023-01-19', '2023-02-06'),
(20, 1, 5, '2023-11-09', '2023-11-25'),
(21, 2, 20, '2023-10-07', '2023-10-14'),
(22, 2, 2, '2023-02-10', NULL),
(23, 5, 22, '2023-03-24', NULL),
(24, 12, 10, '2023-07-27', '2023-08-02'),
(25, 4, 18, '2023-08-22', '2023-09-16'),
(26, 1, 20, '2023-01-17', '2023-02-16'),
(27, 8, 2, '2023-10-16', '2023-10-25'),
(28, 7, 1, '2023-08-11', NULL),
(29, 8, 4, '2023-08-21', '2023-09-14'),
(30, 11, 8, '2023-09-07', '2023-10-04'),
(31, 3, 4, '2023-07-26', NULL),
(32, 7, 10, '2023-04-02', '2023-04-27'),
(33, 8, 2, '2023-09-09', '2023-09-22'),
(34, 4, 9, '2023-02-02', '2023-03-04'),
(35, 3, 12, '2023-01-18', '2023-02-16'),
(36, 4, 14, '2023-09-06', '2023-09-19'),
(37, 5, 4, '2023-06-24', NULL),
(38, 8, 9, '2023-05-09', '2023-05-24'),
(39, 3, 18, '2023-11-28', '2023-12-24'),
(40, 3, 13, '2023-07-29', '2023-08-14'),
(41, 1, 19, '2023-08-19', '2023-09-04'),
(42, 4, 10, '2023-03-27', '2023-04-07'),
(43, 10, 9, '2023-12-21', '2023-12-28'),
(44, 6, 2, '2023-10-25', '2023-11-15'),
(45, 3, 13, '2023-11-23', '2023-12-06'),
(46, 1, 2, '2026-08-18', '2026-09-11'),
(47, 2, 14, '2026-11-24', NULL),
(48, 3, 3, '2026-02-01', NULL),
(49, 11, 9, '2026-10-12', '2026-10-18'),
(50, 3, 14, '2026-02-10', '2026-03-05'),
(51, 6, 6, '2026-07-03', '2026-07-20'),
(52, 8, 19, '2026-10-12', '2026-10-28'),
(53, 4, 4, '2026-06-05', '2026-06-27'),
(54, 10, 4, '2026-07-04', '2026-07-13'),
(55, 7, 13, '2026-07-13', NULL),
(56, 4, 11, '2026-04-16', '2026-04-25'),
(57, 3, 20, '2026-01-05', NULL),
(58, 4, 12, '2026-03-18', '2026-04-02'),
(59, 9, 6, '2026-08-14', '2026-08-26'),
(60, 3, 15, '2026-07-20', '2026-07-30'),
(61, 2, 22, '2026-09-16', '2026-09-29'),
(62, 2, 22, '2026-09-13', NULL),
(63, 1, 13, '2026-08-20', '2026-09-01'),
(64, 7, 18, '2026-01-11', '2026-01-31'),
(65, 2, 21, '2026-01-23', '2026-02-04'),
(66, 8, 15, '2026-05-31', '2026-06-14'),
(67, 12, 10, '2026-11-10', '2026-12-08'),
(68, 1, 2, '2026-05-29', '2026-06-20'),
(69, 5, 15, '2026-01-18', '2026-02-06'),
(70, 5, 18, '2026-03-13', NULL),
(71, 4, 14, '2026-03-01', '2026-03-27'),
(72, 1, 17, '2026-08-11', '2026-09-04'),
(73, 6, 13, '2026-09-08', '2026-09-25'),
(74, 5, 15, '2026-06-05', '2026-06-24'),
(75, 1, 18, '2026-08-14', '2026-09-06'),
(76, 7, 20, '2026-03-19', '2026-03-29'),
(77, 4, 9, '2026-06-23', NULL),
(78, 4, 18, '2026-02-09', '2026-03-09'),
(79, 7, 17, '2026-12-10', '2026-12-15'),
(80, 3, 1, '2026-07-31', '2026-08-27'),
(81, 1, 2, '2026-11-15', '2026-12-10'),
(82, 1, 20, '2026-06-03', '2026-06-30'),
(83, 1, 12, '2026-08-04', NULL),
(84, 5, 1, '2026-03-01', '2026-03-27'),
(85, 1, 1, '2026-10-26', '2026-11-03'),
(86, 8, 2, '2026-08-14', '2026-08-21'),
(87, 5, 9, '2026-12-06', '2026-12-22'),
(88, 1, 4, '2026-10-23', '2026-11-17'),
(89, 2, 21, '2026-10-13', '2026-11-06'),
(90, 1, 3, '2026-05-30', '2026-06-20');


-- ==================== Fonctions d'agrégation de base ====================

-- 1. Compter tous les emprunts (COUNT(*))
SELECT COUNT(*) AS total_emprunts FROM EMPRUNT;

-- 2. Compter les emprunts retournés (COUNT(date_retour))
SELECT COUNT(date_retour) AS emprunts_retournes FROM EMPRUNT;

-- 3. Total des jours d'emprunt (SUM)
-- La colonne 'delai' du cours n'existe pas : on calcule la duree
SELECT SUM(date_retour - date_emprunt) AS total_jours_emprunt FROM EMPRUNT;

-- 4. Année moyenne de publication (AVG)
SELECT AVG(annee_publication) AS annee_moyenne FROM OUVRAGE;

-- 5. Années de publication min et max (MIN, MAX)
SELECT MIN(annee_publication) AS annee_min, MAX(annee_publication) AS annee_max
FROM OUVRAGE;


-- ==================== GROUP BY et HAVING ====================

-- 6. Nombre d'ouvrages par auteur
SELECT a.nom AS auteur, COUNT(o.id) AS nombre_ouvrages
FROM AUTEUR a
JOIN AUTEUR_OUVRAGE ao ON a.id = ao.id_auteur
JOIN OUVRAGE o ON ao.id_ouvrage = o.id
GROUP BY a.nom
ORDER BY nombre_ouvrages DESC;

-- 7. Auteurs ayant écrit plus de 2 ouvrages
SELECT a.nom AS auteur, COUNT(o.id) AS nombre_ouvrages
FROM AUTEUR a
JOIN AUTEUR_OUVRAGE ao ON a.id = ao.id_auteur
JOIN OUVRAGE o ON ao.id_ouvrage = o.id
GROUP BY a.nom
HAVING COUNT(o.id) > 2
ORDER BY nombre_ouvrages DESC;

-- 8. Combinaison de WHERE (lignes) et HAVING (groupes)
SELECT m.nom AS membre, COUNT(e.id) AS nb_emprunts
FROM MEMBRE m
JOIN EMPRUNT e ON m.id = e.id_membre
JOIN OUVRAGE o ON e.id_ouvrage = o.id
WHERE o.disponible = TRUE
GROUP BY m.nom
HAVING COUNT(e.id) > 3;


-- ==================== Agrégations avec jointures et CASE ====================

-- 9. Nombre d'emprunts par mois et par année
SELECT
  EXTRACT(YEAR FROM e.date_emprunt) AS annee,
  EXTRACT(MONTH FROM e.date_emprunt) AS mois,
  COUNT(*) AS nb_emprunts
FROM EMPRUNT e
GROUP BY EXTRACT(YEAR FROM e.date_emprunt), EXTRACT(MONTH FROM e.date_emprunt)
ORDER BY annee, mois;

-- 10. Taux de disponibilité par catégorie
SELECT o.categorie,
  COUNT(*) AS total_ouvrages,
  SUM(CASE WHEN o.disponible THEN 1 ELSE 0 END) AS disponibles,
  ROUND(SUM(CASE WHEN o.disponible THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS taux_disponibilite
FROM OUVRAGE o
GROUP BY o.categorie
ORDER BY taux_disponibilite DESC;

-- 11. Emprunts en cours et retournés par membre
SELECT m.nom AS membre,
  SUM(CASE WHEN e.date_retour IS NULL THEN 1 ELSE 0 END) AS emprunts_en_cours,
  SUM(CASE WHEN e.date_retour IS NOT NULL THEN 1 ELSE 0 END) AS emprunts_retournes
FROM MEMBRE m
JOIN EMPRUNT e ON m.id = e.id_membre
GROUP BY m.nom;


-- ==================== Sous-requêtes et CTE ====================

-- 12. Ouvrages empruntés plus que la moyenne
SELECT o.titre, COUNT(e.id) AS nb_emprunts
FROM OUVRAGE o
JOIN EMPRUNT e ON o.id = e.id_ouvrage
GROUP BY o.titre
HAVING COUNT(e.id) > (
  SELECT AVG(nb) FROM (
    SELECT COUNT(*) AS nb FROM EMPRUNT GROUP BY id_ouvrage
  ) AS stats
);

-- 13. Membres au-dessus de la moyenne d'emprunts
SELECT m.nom, COUNT(e.id) AS nb_emprunts
FROM MEMBRE m
JOIN EMPRUNT e ON m.id = e.id_membre
GROUP BY m.nom
HAVING COUNT(e.id) > (
  SELECT COUNT(*) / COUNT(DISTINCT id_membre) FROM EMPRUNT
);

-- 14. Même analyse des ouvrages avec une CTE (WITH)
WITH stats_emprunts AS (
  SELECT id_ouvrage, COUNT(*) AS nb_emprunts
  FROM EMPRUNT
  GROUP BY id_ouvrage
)
SELECT o.titre, s.nb_emprunts
FROM stats_emprunts s
JOIN OUVRAGE o ON s.id_ouvrage = o.id
WHERE s.nb_emprunts > (SELECT AVG(nb_emprunts) FROM stats_emprunts)
ORDER BY s.nb_emprunts DESC;


-- ==================== Agrégations avancées ====================

-- 15. Membres distincts ayant emprunté (COUNT DISTINCT)
SELECT COUNT(DISTINCT id_membre) AS nb_membres_actifs
FROM EMPRUNT;

-- 16. Non retournés et durée moyenne par année
SELECT EXTRACT(YEAR FROM date_emprunt) AS annee,
  SUM(CASE WHEN date_retour IS NULL THEN 1 ELSE 0 END) AS non_retournes,
  AVG(CASE WHEN date_retour IS NOT NULL THEN (date_retour - date_emprunt)
      ELSE NULL END) AS duree_moyenne_retour
FROM EMPRUNT
GROUP BY EXTRACT(YEAR FROM date_emprunt);

-- 17. Premier et dernier emprunt
SELECT MIN(date_emprunt) AS premier_emprunt,
  MAX(date_emprunt) AS dernier_emprunt,
  (MAX(date_emprunt) - MIN(date_emprunt)) AS duree_activite_jours
FROM EMPRUNT;

-- 18. Plusieurs niveaux de regroupement (GROUPING SETS)
SELECT categorie, annee_publication, COUNT(*) AS nb_ouvrages
FROM OUVRAGE
GROUP BY GROUPING SETS (
  (categorie),
  (annee_publication),
  (categorie, annee_publication),
  ()
);


-- ==================== Exercice : rapport mensuel 2023 ====================

-- 19. Emprunts et retours par mois
SELECT
  EXTRACT(YEAR FROM e.date_emprunt) AS annee,
  EXTRACT(MONTH FROM e.date_emprunt) AS mois,
  COUNT(*) AS nb_emprunts,
  COUNT(e.date_retour) AS nb_retours
FROM EMPRUNT e
WHERE EXTRACT(YEAR FROM e.date_emprunt) = 2023
GROUP BY EXTRACT(YEAR FROM e.date_emprunt), EXTRACT(MONTH FROM e.date_emprunt)
ORDER BY annee, mois;

-- 20. Ajout du taux de disponibilité (CTE + CROSS JOIN)
WITH disponibilite AS (
  SELECT COUNT(*) AS total_ouvrages,
    SUM(CASE WHEN disponible THEN 1 ELSE 0 END) AS nb_disponibles
  FROM OUVRAGE
)
SELECT
  EXTRACT(YEAR FROM e.date_emprunt) AS annee,
  EXTRACT(MONTH FROM e.date_emprunt) AS mois,
  COUNT(*) AS nb_emprunts,
  COUNT(e.date_retour) AS nb_retours,
  d.total_ouvrages, d.nb_disponibles,
  ROUND(d.nb_disponibles * 100.0 / d.total_ouvrages, 2) AS taux_disponibilite
FROM EMPRUNT e
CROSS JOIN disponibilite d
WHERE EXTRACT(YEAR FROM e.date_emprunt) = 2023
GROUP BY EXTRACT(YEAR FROM e.date_emprunt), EXTRACT(MONTH FROM e.date_emprunt),
  d.total_ouvrages, d.nb_disponibles
ORDER BY annee, mois;


-- ==================== Exercice : membres les plus actifs ====================

-- 21. Étape 1 : filtrer les 12 derniers mois
SELECT m.nom AS membre,
  COUNT(e.id) AS nb_emprunts,
  SUM(CASE WHEN e.date_retour IS NOT NULL THEN 1 ELSE 0 END) AS nb_retours
FROM MEMBRE m
JOIN EMPRUNT e ON m.id = e.id_membre
WHERE e.date_emprunt >= CURRENT_DATE - INTERVAL '12 months'
GROUP BY m.nom;

-- 22. Étape 2 : calculer le taux de retour
SELECT m.nom AS membre,
  COUNT(e.id) AS nb_emprunts,
  SUM(CASE WHEN e.date_retour IS NOT NULL THEN 1 ELSE 0 END) AS nb_retours,
  ROUND(SUM(CASE WHEN e.date_retour IS NOT NULL THEN 1 ELSE 0 END) * 100.0 / COUNT(e.id), 2) AS taux_retour
FROM MEMBRE m
JOIN EMPRUNT e ON m.id = e.id_membre
WHERE e.date_emprunt >= CURRENT_DATE - INTERVAL '12 months'
GROUP BY m.nom
HAVING COUNT(e.id) > 0;

-- 23. Étape 3 : trier et garder le top 10
SELECT m.nom AS membre,
  COUNT(e.id) AS nb_emprunts,
  SUM(CASE WHEN e.date_retour IS NOT NULL THEN 1 ELSE 0 END) AS nb_retours,
  ROUND(SUM(CASE WHEN e.date_retour IS NOT NULL THEN 1 ELSE 0 END) * 100.0 / COUNT(e.id), 2) AS taux_retour
FROM MEMBRE m
JOIN EMPRUNT e ON m.id = e.id_membre
WHERE e.date_emprunt >= CURRENT_DATE - INTERVAL '12 months'
GROUP BY m.nom
HAVING COUNT(e.id) > 0
ORDER BY nb_emprunts DESC
LIMIT 10;

-- 24. Variante : taux de retour d'au moins 50 %
SELECT m.nom AS membre,
  COUNT(e.id) AS nb_emprunts,
  SUM(CASE WHEN e.date_retour IS NOT NULL THEN 1 ELSE 0 END) AS nb_retours,
  ROUND(SUM(CASE WHEN e.date_retour IS NOT NULL THEN 1 ELSE 0 END) * 100.0 / COUNT(e.id), 2) AS taux_retour
FROM MEMBRE m
JOIN EMPRUNT e ON m.id = e.id_membre
WHERE e.date_emprunt >= CURRENT_DATE - INTERVAL '12 months'
GROUP BY m.nom
HAVING COUNT(e.id) > 0
   AND SUM(CASE WHEN e.date_retour IS NOT NULL THEN 1 ELSE 0 END) * 100.0 / COUNT(e.id) >= 50
ORDER BY nb_emprunts DESC
LIMIT 10;


-- ==================== Optimisation ====================

-- 25. Création d'index
CREATE INDEX IF NOT EXISTS idx_emprunt_date ON EMPRUNT(date_emprunt);
CREATE INDEX IF NOT EXISTS idx_emprunt_membre_date ON EMPRUNT(id_membre, date_emprunt);

-- Verification
SELECT indexname, indexdef FROM pg_indexes WHERE tablename = 'emprunt';

-- 26. Filtrer par plage de dates
SELECT COUNT(*) AS emprunts_2023
FROM EMPRUNT
WHERE date_emprunt >= '2023-01-01' AND date_emprunt < '2024-01-01';

-- 27. Analyser le plan avec EXPLAIN ANALYZE
EXPLAIN ANALYZE
SELECT m.nom, COUNT(e.id)
FROM MEMBRE m
JOIN EMPRUNT e ON m.id = e.id_membre
GROUP BY m.nom;

-- 28. Agrégation partielle : par jour, puis par mois
WITH agr_jour AS (
  SELECT date_emprunt::DATE AS jour, COUNT(*) AS nb
  FROM EMPRUNT
  GROUP BY date_emprunt::DATE
)
SELECT EXTRACT(MONTH FROM jour) AS mois, SUM(nb) AS total
FROM agr_jour
GROUP BY EXTRACT(MONTH FROM jour);


-- ==================== Gestion des valeurs NULL ====================

-- 29. Comportement de COUNT, AVG et SUM face à NULL
DROP TABLE IF EXISTS test_null;
CREATE TABLE test_null (valeur INT);
INSERT INTO test_null VALUES (10), (20), (NULL), (30);

SELECT COUNT(*) AS total_lignes,
  COUNT(valeur) AS non_null,
  AVG(valeur) AS moyenne,
  SUM(valeur) AS somme
FROM test_null;

-- 30. Remplacer NULL avec COALESCE
DROP TABLE IF EXISTS test_null;
CREATE TABLE test_null (valeur INT);
INSERT INTO test_null VALUES (10), (20), (NULL), (30);

SELECT SUM(COALESCE(valeur, 0)) AS somme_sure
FROM test_null;

-- 31. Durée moyenne des emprunts retournés
SELECT AVG(CASE WHEN date_retour IS NOT NULL THEN (date_retour - date_emprunt)
           ELSE NULL END) AS duree_moyenne
FROM EMPRUNT;
