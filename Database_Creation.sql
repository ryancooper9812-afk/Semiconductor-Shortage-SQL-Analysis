PRAGMA foreign_keys = ON;
DROP TABLE IF EXISTS observations;
DROP TABLE IF EXISTS indicators;
CREATE TABLE indicators (
 indicator_id INTEGER PRIMARY KEY,
 name TEXT NOT NULL UNIQUE
);
INSERT INTO indicators VALUES (1,'Producer price'),(2,'Export price'),(3,'Import price'),(4,'Employment'),(5,'Other export price'),(6,'Production weight'),(7,'Capital import price'),(8,'Capital export price'),(9,'Broader production');
CREATE TABLE observations (
 date TEXT NOT NULL,
 indicator_id INTEGER NOT NULL REFERENCES indicators(indicator_id),
 value REAL NOT NULL,
 PRIMARY KEY(date,indicator_id)
);
INSERT INTO observations SELECT date, 1, producer FROM semiconductor WHERE producer IS NOT NULL;
INSERT INTO observations SELECT date, 2, export_price FROM semiconductor WHERE export_price IS NOT NULL;
INSERT INTO observations SELECT date, 3, import_price FROM semiconductor WHERE import_price IS NOT NULL;
INSERT INTO observations SELECT date, 4, CAST(employment AS INTEGER) FROM semiconductor WHERE employment IS NOT NULL;
INSERT INTO observations SELECT date, 5, other_export FROM semiconductor WHERE other_export IS NOT NULL;
INSERT INTO observations SELECT date, 6, weight FROM semiconductor WHERE weight IS NOT NULL;
INSERT INTO observations SELECT date, 7, capital_import FROM semiconductor WHERE capital_import IS NOT NULL;
INSERT INTO observations SELECT date, 8, capital_export FROM semiconductor WHERE capital_export IS NOT NULL;
INSERT INTO observations SELECT date, 9, production FROM semiconductor WHERE production IS NOT NULL;
-- The source has gaps; only measured observations are stored.
SELECT COUNT(*) AS observations FROM observations;
PRAGMA foreign_key_check;
