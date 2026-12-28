# Lab 5 : Agrégation, groupements et analyses (SQL)

Analyse des données d'une base `bibliotheque` avec PostgreSQL.

## Fichiers

- `lab5_complet.sql` : création de la base, données et toutes les requêtes
- `README.md` : description des étapes

## Base de données

- `AUTEUR`, `OUVRAGE`, `AUTEUR_OUVRAGE` (liaison N:N), `MEMBRE`, `EMPRUNT`
- Une colonne `categorie` est ajoutée à `OUVRAGE` pour les analyses par catégorie.

## Exécution

Dans un SGBD PostgreSQL (par exemple DB Fiddle en ligne), exécuter `lab5_complet.sql`, ou d'abord la création de la base puis chaque requête séparément.

## Étapes

### Fonctions d'agrégation de base

1. Compter tous les emprunts (COUNT(*))
2. Compter les emprunts retournés (COUNT(date_retour))
3. Total des jours d'emprunt (SUM)
4. Année moyenne de publication (AVG)
5. Années de publication min et max (MIN, MAX)

### GROUP BY et HAVING

6. Nombre d'ouvrages par auteur
7. Auteurs ayant écrit plus de 2 ouvrages
8. Combinaison de WHERE (lignes) et HAVING (groupes)

### Agrégations avec jointures et CASE

9. Nombre d'emprunts par mois et par année
10. Taux de disponibilité par catégorie
11. Emprunts en cours et retournés par membre

### Sous-requêtes et CTE

12. Ouvrages empruntés plus que la moyenne
13. Membres au-dessus de la moyenne d'emprunts
14. Même analyse des ouvrages avec une CTE (WITH)

### Agrégations avancées

15. Membres distincts ayant emprunté (COUNT DISTINCT)
16. Non retournés et durée moyenne par année
17. Premier et dernier emprunt
18. Plusieurs niveaux de regroupement (GROUPING SETS)

### Exercice : rapport mensuel 2023

19. Emprunts et retours par mois
20. Ajout du taux de disponibilité (CTE + CROSS JOIN)

### Exercice : membres les plus actifs

21. Étape 1 : filtrer les 12 derniers mois
22. Étape 2 : calculer le taux de retour
23. Étape 3 : trier et garder le top 10
24. Variante : taux de retour d'au moins 50 %

### Optimisation

25. Création d'index
26. Filtrer par plage de dates
27. Analyser le plan avec EXPLAIN ANALYZE
28. Agrégation partielle : par jour, puis par mois

### Gestion des valeurs NULL

29. Comportement de COUNT, AVG et SUM face à NULL
30. Remplacer NULL avec COALESCE
31. Durée moyenne des emprunts retournés

## Remarques

- `SUM(delai)` du cours est remplacé par `SUM(date_retour - date_emprunt)`, car la colonne `delai` n'existe pas.
- `WHERE` filtre les lignes avant le regroupement, `HAVING` filtre les groupes après.
- Les requêtes sur les 12 derniers mois dépendent de la date d'exécution.
