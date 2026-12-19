
CREATE TABLE categories (
    id_categorie INT PRIMARY KEY,
    nom_categorie VARCHAR(100) NOT NULL
);

CREATE TABLE livres (
    id_livre INT PRIMARY KEY,
    titre VARCHAR(200) NOT NULL,
    id_categorie INT,
    prix DECIMAL(8,2),
    FOREIGN KEY (id_categorie) REFERENCES categories(id_categorie)
);

CREATE TABLE membres (
    id_membre INT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    date_inscription DATE
);

CREATE TABLE emprunts (
    id_emprunt INT PRIMARY KEY,
    id_livre INT,
    id_membre INT,
    date_emprunt DATE,
    date_retour DATE, 
    FOREIGN KEY (id_livre) REFERENCES livres(id_livre),
    FOREIGN KEY (id_membre) REFERENCES membres(id_membre)
);

-- Données d'exemple (optionnel pour tester les requêtes)
INSERT INTO categories (id_categorie, nom_categorie) VALUES
(1, 'Informatique'),
(2, 'Littérature'),
(3, 'Sciences'),
(4, 'Histoire');

INSERT INTO livres (id_livre, titre, id_categorie, prix) VALUES
(1, 'Introduction à SQL', 1, 250.00),
(2, 'Algorithmes Avancés', 1, 320.00),
(3, 'Les Misérables', 2, 120.00),
(4, 'Le Petit Prince', 2, 85.00),
(5, 'Physique Quantique', 3, 290.00),
(6, 'Histoire du Maroc', 4, 180.00),
(7, 'Base de données Relationnelles', 1, NULL); 

INSERT INTO membres (id_membre, nom, date_inscription) VALUES
(1, 'Ahmed Benali', '2025-09-15'),
(2, 'Sara El Amrani', '2025-11-02'),
(3, 'Youssef Tazi', '2026-01-10'),
(4, 'Khadija Mansouri', '2026-02-20');

INSERT INTO emprunts (id_emprunt, id_livre, id_membre, date_emprunt, date_retour) VALUES
(1, 1, 1, '2026-10-05', '2026-10-19'),
(2, 2, 1, '2026-10-12', '2026-10-25'),
(3, 3, 2, '2026-11-01', '2026-11-15'),
(4, 5, 1, '2026-11-10', NULL),
(5, 1, 3, '2026-11-18', '2026-12-01'),
(6, 4, 2, '2026-12-02', NULL),
(7, 6, 4, '2026-12-05', NULL);

-- ------------------------------------------------------------
-- ÉTAPE 3 : Les fonctions d'agrégation de base
-- ------------------------------------------------------------
SELECT 
    COUNT(*) AS total_livres,
    SUM(prix) AS valeur_totale_bibliotheque,
    ROUND(AVG(prix), 2) AS prix_moyen_livre,
    MIN(prix) AS livre_moins_cher,
    MAX(prix) AS livre_plus_cher
FROM livres;


-- La clause GROUP BY : segmenter les données

SELECT 
    id_categorie,
    COUNT(*) AS nombre_livres,
    ROUND(AVG(prix), 2) AS prix_moyen
FROM livres
GROUP BY id_categorie;

-- Filtrer les groupes avec HAVING

SELECT 
    id_categorie,
    COUNT(*) AS nombre_livres
FROM livres
GROUP BY id_categorie
HAVING COUNT(*) > 5;

-- ------------------------------------------------------------
-- ÉTAPE 6 : Agrégations avec jointures complexes
-- ------------------------------------------------------------
SELECT 
    c.nom_categorie,
    COUNT(e.id_emprunt) AS total_emprunts,
    COALESCE(SUM(l.prix), 0) AS valeur_livres_empruntes
FROM categories c
JOIN livres l ON c.id_categorie = l.id_categorie
LEFT JOIN emprunts e ON l.id_livre = e.id_livre
GROUP BY c.id_categorie, c.nom_categorie
ORDER BY total_emprunts DESC;


--  Sous-requêtes et agrégations

SELECT titre, prix
FROM livres
WHERE prix > (
    SELECT AVG(prix) FROM livres
)
ORDER BY prix DESC;

--  Fonctions d'agrégation avancées (Window Functions)

SELECT 
    c.nom_categorie,
    COUNT(DISTINCT e.id_membre) AS membres_uniques,
    COUNT(e.id_emprunt) AS total_emprunts,
    RANK() OVER (ORDER BY COUNT(e.id_emprunt) DESC) AS classement
FROM categories c
JOIN livres l ON c.id_categorie = l.id_categorie
LEFT JOIN emprunts e ON l.id_livre = e.id_livre
GROUP BY c.id_categorie, c.nom_categorie;


-- Exercice - Rapport mensuel d'activité

SELECT 
    DATE_TRUNC('month', date_emprunt) AS mois,
    COUNT(*) AS nombre_emprunts,
    COUNT(DISTINCT id_membre) AS membres_actifs
FROM emprunts
WHERE EXTRACT(YEAR FROM date_emprunt) = 2026
GROUP BY mois
ORDER BY mois;


--  Exercice - Analyse des membres les plus actifs

SELECT 
    m.nom,
    COUNT(e.id_emprunt) AS total_emprunts,
    COUNT(e.date_retour) AS livres_retournes
FROM membres m
JOIN emprunts e ON m.id_membre = e.id_membre
WHERE e.date_emprunt >= CURRENT_DATE - INTERVAL '3 months'
GROUP BY m.id_membre, m.nom
HAVING COUNT(e.id_emprunt) >= 2
ORDER BY total_emprunts DESC
LIMIT 5;


-- Optimisation des requêtes d'agrégation
CREATE INDEX idx_emprunts_date ON emprunts(date_emprunt);
CREATE INDEX idx_emprunts_membre ON emprunts(id_membre);
CREATE INDEX idx_livres_categorie ON livres(id_categorie);

--  Gestion des valeurs NULL dans les agrégations

SELECT 
    COUNT(*) AS total_emprunts,
    COUNT(date_retour) AS emprunts_retournes,
    COUNT(*) - COUNT(date_retour) AS non_retournes,
    ROUND(AVG(COALESCE(l.prix, 0)), 2) AS prix_moyen_avec_null_a_zero
FROM emprunts e
JOIN livres l ON e.id_livre = l.id_livre;
