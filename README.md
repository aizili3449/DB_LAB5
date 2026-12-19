# Lab 5 : 

## Schéma de la base de données

- `categories(id_categorie, nom_categorie)`
- `livres(id_livre, titre, id_categorie, prix)`
- `membres(id_membre, nom, date_inscription)`
- `emprunts(id_emprunt, id_livre, id_membre, date_emprunt, date_retour)`

## Contenu (.SQL):

1. **Introduction et Prérequis** : Objectifs et outils requis (DBeaver, pgAdmin, MySQL Workbench).
2. **Rappel du schéma de données** : Création des 4 tables relationnelles et insertion de données d'exemple.
3. **Les fonctions d'agrégation de base** : `COUNT`, `SUM`, `AVG`, `MIN`, `MAX`.
4. **La clause GROUP BY** : Segmentation des livres et prix moyen par catégorie.
5. **Filtrer les groupes avec HAVING** : Distinction entre `WHERE` et `HAVING`.
6. **Agrégations avec jointures complexes** : Combinaison de `JOIN`, `LEFT JOIN` et `GROUP BY`.
7. **Sous-requêtes et agrégations** : Livres dont le prix est supérieur à la moyenne.
8. **Fonctions d'agrégation avancées** : Utilisation de `COUNT(DISTINCT)` et de la fonction de fenêtrage `RANK() OVER(...)`.
9. **Exercice : Rapport mensuel d'activité** : Statistiques mensuelles des emprunts et membres actifs.
10. **Exercice : Analyse des membres les plus actifs** : Top 5 des membres sur les 3 derniers mois.
11. **Optimisation des requêtes d'agrégation** : Création d'index (`CREATE INDEX`) et analyse avec `EXPLAIN ANALYZE`.
12. **Gestion des valeurs NULL dans les agrégations** : Utilisation de `COUNT(colonne)` vs `COUNT(*)` et `COALESCE`.
## screenshots :
![](screenshots/Result1.png)
![](screenshots/Result2.png)
![](screenshots/Result3.png)
![](screenshots/Result4.png)
![](screenshots/Result5.png)
![](screenshots/Result6.png)
![](screenshots/action.png)
