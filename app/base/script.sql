-- =====================================================
-- BUDGET DES CITOYENS 2025 - BASE DE DONNÉES MYSQL
-- Compatible phpMyAdmin / Flight MVC
-- =====================================================

DROP DATABASE IF EXISTS budget_2025;
CREATE DATABASE budget_2025 CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE budget_2025;

-- =====================
-- TABLES PRINCIPALES
-- =====================




CREATE TABLE macro_aggregates (
  id INT AUTO_INCREMENT PRIMARY KEY,
  year INT NOT NULL,
  pib_nominal_milliards DECIMAL(18,2),
  growth_rate DECIMAL(5,2),
  cpi_end_period DECIMAL(5,2),
  public_expenses_ratio DECIMAL(5,2),
  solde_global DECIMAL(7,2),
  solde_primaire DECIMAL(12,2),
  fx_dollar_ariary DECIMAL(10,2),
  fx_euro_ariary DECIMAL(10,2),
  public_investment_pct DECIMAL(5,2),
  private_investment_pct DECIMAL(5,2),
  pressure_fiscal_pct DECIMAL(5,2)
);

CREATE TABLE sector_growth (
  id INT AUTO_INCREMENT PRIMARY KEY,
  year INT NOT NULL,
  sector VARCHAR(255) NOT NULL,
  growth DECIMAL(6,2)
);

CREATE TABLE ministries (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  budget_milliards DECIMAL(18,2),
  year INT NOT NULL
);

CREATE TABLE recettes (
  id INT AUTO_INCREMENT PRIMARY KEY,
  year INT NOT NULL,
  category VARCHAR(100) NOT NULL,
  subcategory VARCHAR(100),
  amount_milliards DECIMAL(18,2),
  notes TEXT
);

CREATE TABLE recettes_nature (
  id INT AUTO_INCREMENT PRIMARY KEY,
  year INT NOT NULL,
  nature VARCHAR(255),
  amount_milliards DECIMAL(18,2)
);

CREATE TABLE depenses (
  id INT AUTO_INCREMENT PRIMARY KEY,
  year INT NOT NULL,
  rubric VARCHAR(255),
  amount_milliards DECIMAL(18,2)
);

CREATE TABLE depenses_ministere (
  id INT AUTO_INCREMENT PRIMARY KEY,
  year INT NOT NULL,
  ministere_id INT,
  amount_milliards DECIMAL(18,2),
  FOREIGN KEY (ministere_id) REFERENCES ministries(id) ON DELETE SET NULL
);

CREATE TABLE investissements (
  id INT AUTO_INCREMENT PRIMARY KEY,
  year INT NOT NULL,
  source VARCHAR(100),
  amount_milliards DECIMAL(18,2)
);

CREATE TABLE deficit (
  id INT AUTO_INCREMENT PRIMARY KEY,
  year INT NOT NULL,
  deficit_milliards DECIMAL(18,2),
  financed_externe_milliards DECIMAL(18,2),
  financed_interne_milliards DECIMAL(18,2)
);

CREATE TABLE dispositions (
  id INT AUTO_INCREMENT PRIMARY KEY,
  year INT NOT NULL,
  category VARCHAR(100),
  article_ref VARCHAR(100),
  summary TEXT
);

CREATE TABLE glossaire (
  id INT AUTO_INCREMENT PRIMARY KEY,
  term VARCHAR(100),
  definition TEXT
);

-- =====================
-- DONNÉES INITIALES
-- =====================

INSERT INTO macro_aggregates (year, pib_nominal_milliards, growth_rate, cpi_end_period, public_expenses_ratio, solde_global, solde_primaire, fx_dollar_ariary, fx_euro_ariary, public_investment_pct, private_investment_pct, pressure_fiscal_pct)
VALUES
(2024, 78945.40, 4.40, 8.20, 16.20, -4.30, 214.20, 4508.60, 4905.50, 6.10, 14.60, 10.60),
(2025, 88851.60, 5.00, 7.10, 18.40, -4.10, 1097.60, 4688.80, 5275.20, 9.60, 12.00, 11.20);

INSERT INTO sector_growth (year, sector, growth) VALUES
(2024,'Secteur primaire',5.3),(2025,'Secteur primaire',7.8),
(2024,'Agriculture',6.0),(2025,'Agriculture',9.5),
(2024,'Élevage et pêche',3.9),(2025,'Élevage et pêche',4.0),
(2024,'Industrie extractive',-20.8),(2025,'Industrie extractive',4.0),
(2024,'Textile',31.6),(2025,'Textile',4.0),
(2024,'Secteur tertiaire',5.0),(2025,'Secteur tertiaire',5.4);

INSERT INTO ministries (name, budget_milliards, year) VALUES
('Présidence de la République',224.7,2025),
('Sénat',21.3,2025),
('Assemblée Nationale',85.9,2025),
('Haute Cour Constitutionnelle',9.3,2025),
('Primature',339.9,2025),
('Ministère de la Défense Nationale',543.2,2025),
('Ministère des Affaires Étrangères',104.7,2025),
('Ministère de la Justice',219.8,2025),
('Ministère de l’Intérieur',134.7,2025),
('Ministère de l’Économie et des Finances',2332.7,2025),
('Ministère de la Sécurité Publique',229.2,2025),
('Ministère de la Décentralisation et de l’Aménagement du Territoire',568.1,2025),
('Ministère du Tourisme et de l’Artisanat',43.9,2025),
('Ministère de l’Éducation Nationale',1562.0,2025),
('Ministère de la Santé Publique',921.0,2025),
('Ministère des Travaux Publics',2327.5,2025),
('Ministère de l’Énergie et des Hydrocarbures',1332.0,2025),
('Ministère de l’Agriculture et de l’Élevage',795.5,2025),
('Ministère de l’Eau, de l’Assainissement et de l’Hygiène',600.2,2025);

INSERT INTO recettes_nature (year, nature, amount_milliards) VALUES
(2024,'Total Recettes fiscales intérieures',4636.5),
(2025,'Total Recettes fiscales intérieures',5628.4),
(2024,'Impôt sur les revenus',1179.0),
(2025,'Impôt sur les revenus',1411.4),
(2024,'TVA (incl. TTM)',1400.2),
(2025,'TVA (incl. TTM)',1742.2),
(2024,'Droit d’Accise',754.1),
(2025,'Droit d’Accise',955.4),
(2024,'Total Recettes douanières',3768.0),
(2025,'Total Recettes douanières',4366.0),
(2024,'Total Recettes non fiscales',345.8),
(2025,'Total Recettes non fiscales',491.7),
(2024,'Dons capital',1086.0),
(2025,'Dons capital',2445.6);

INSERT INTO recettes (year, category, subcategory, amount_milliards, notes) VALUES
(2025,'fiscale','total',5628.4,'Recettes fiscales intérieures LF 2025'),
(2025,'douane','total',4366.0,'Recettes douanières LF 2025'),
(2025,'non_fiscale','total',491.7,'Recettes non fiscales LF 2025'),
(2025,'dons','total',2445.6,'Dons LF 2025');

INSERT INTO depenses (year, rubric, amount_milliards) VALUES
(2024,'Total dépenses publiques',12782.4),
(2025,'Total dépenses publiques',16304.9),
(2025,'Intérêts de la dette',756.5),
(2025,'Dépenses de fonctionnement',6150.7),
(2025,'Dépenses d’investissement',8537.2);

INSERT INTO investissements (year, source, amount_milliards) VALUES
(2024,'PIP interne',1262.5),
(2024,'PIP externe',3574.3),
(2025,'PIP interne',2377.3),
(2025,'PIP externe',6159.9),
(2025,'Total PIP',8537.2);

INSERT INTO deficit (year, deficit_milliards, financed_externe_milliards, financed_interne_milliards)
VALUES (2025,3642.2,3147.6,494.6);

INSERT INTO dispositions (year, category, article_ref, summary) VALUES
(2025,'TTM','Art. 03.02.14-18','Taxe sur les transactions mobiles à 0.5%, exonération pour transferts <150 000 Ar'),
(2025,'TVA','Art. 06.01.12','TVA 10% sur le gaz butane'),
(2025,'IR','Art. 01.01.14','Minima de perception pour les compagnies pétrolières');

INSERT INTO glossaire (term, definition) VALUES
('PIB','Produit Intérieur Brut : valeur totale des biens et services produits sur le territoire'),
('TTM','Taxe sur les Transactions Mobiles : 0,5% sur les paiements mobiles'),
('PIP','Programme d’Investissements Publics : projets d’investissement financés par l’État');

-- =====================
-- VUES POUR AFFICHAGE
-- =====================

CREATE OR REPLACE VIEW v_tableau_1 AS
SELECT year, pib_nominal_milliards, growth_rate, cpi_end_period, public_expenses_ratio, solde_global, solde_primaire, fx_dollar_ariary, fx_euro_ariary, public_investment_pct, private_investment_pct, pressure_fiscal_pct
FROM macro_aggregates ORDER BY year;

CREATE OR REPLACE VIEW v_tableau_2 AS
SELECT year, sector, growth
FROM sector_growth ORDER BY year, sector;

CREATE OR REPLACE VIEW v_tableau_3 AS
SELECT year, nature, amount_milliards
FROM recettes_nature
WHERE nature LIKE '%Impôt%' OR nature LIKE '%TVA%' OR nature LIKE '%Accise%'
ORDER BY year, nature;

CREATE OR REPLACE VIEW v_tableau_4 AS
SELECT year, nature, amount_milliards
FROM recettes_nature
WHERE nature LIKE '%douane%' OR nature LIKE '%importation%' OR nature LIKE '%pétrol%'
ORDER BY year, nature;

CREATE OR REPLACE VIEW v_tableau_5 AS
SELECT year, nature, amount_milliards
FROM recettes_nature
WHERE nature LIKE '%non fiscales%' OR nature LIKE '%redevance%' OR nature LIKE '%dividende%'
ORDER BY year, nature;

CREATE OR REPLACE VIEW v_tableau_6 AS
SELECT year, nature, amount_milliards
FROM recettes_nature
WHERE nature LIKE 'Dons%'
ORDER BY year, nature;

CREATE OR REPLACE VIEW v_tableau_7 AS
SELECT year, rubric, amount_milliards
FROM depenses
ORDER BY year, rubric;

CREATE OR REPLACE VIEW v_tableau_10 AS
SELECT year, name AS ministere, budget_milliards
FROM ministries ORDER BY budget_milliards DESC;

CREATE OR REPLACE VIEW v_deficit AS
SELECT year, deficit_milliards, financed_externe_milliards, financed_interne_milliards
FROM deficit;

CREATE OR REPLACE VIEW v_dispositions AS
SELECT year, category, article_ref, summary
FROM dispositions ORDER BY category;

CREATE OR REPLACE VIEW v_glossaire AS
SELECT term, definition
FROM glossaire ORDER BY term;

-- =====================
-- FIN DU SCRIPT
-- =====================
