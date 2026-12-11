-- Run after Data_Cleaning.sql, which stores employment as whole people.
PRAGMA foreign_keys = ON;
BEGIN;
DROP VIEW IF EXISTS monthly_summary;
DROP TABLE IF EXISTS observations;
DROP TABLE IF EXISTS indicators;
DROP TABLE IF EXISTS months;
CREATE TABLE months (month_date TEXT PRIMARY KEY NOT NULL, year INTEGER NOT NULL, month INTEGER NOT NULL CHECK(month BETWEEN 1 AND 12));
CREATE TABLE indicators (indicator_id INTEGER PRIMARY KEY, indicator_name TEXT NOT NULL UNIQUE, source_column TEXT NOT NULL UNIQUE);
CREATE TABLE observations (month_date TEXT NOT NULL REFERENCES months(month_date), indicator_id INTEGER NOT NULL REFERENCES indicators(indicator_id), value NUMERIC NOT NULL, PRIMARY KEY(month_date,indicator_id));
INSERT INTO months SELECT date, CAST(substr(date,1,4) AS INTEGER), CAST(substr(date,6,2) AS INTEGER) FROM semiconductor;
INSERT INTO indicators VALUES
(1,'Producer price index','Producer Price Index(By  Industry in $)'),
(2,'Semiconductor export price index','Export Price Index(End Use of semiconductors)'),
(3,'Semiconductor import price index','Import Price Index(in $ End Use of semiconductors)'),
(4,'Semiconductor employment','No. of employed peoples in semiconductor industry'),
(5,'Export price index excluding semiconductors','Export Price Index (End use excluding without semiconductors)'),
(6,'Relative importance weight','Relative Importance Weights (Contribution to the Total Industrial Production Index % WISE)'),
(7,'Capital goods import price index excluding computers, peripherals and semiconductors','Import Price Index (End Use): Capital Goods, Excluding Computers, Peripherals, and Semiconductors'),
(8,'Capital goods export price index excluding computers, peripherals and semiconductors','Export Price Index(End Use): Capital Goods, Excluding Computers, Peripherals, and Semiconductors'),
(9,'Non-energy industrial production index excluding specified industries','Industrial Production: Non-Energy Excluding Motor Vehicles & Parts, Computers, Communications Equipment, and Semiconductors');
INSERT INTO observations SELECT date, 1, producer FROM semiconductor WHERE producer IS NOT NULL;
INSERT INTO observations SELECT date, 2, export_price FROM semiconductor WHERE export_price IS NOT NULL;
INSERT INTO observations SELECT date, 3, import_price FROM semiconductor WHERE import_price IS NOT NULL;
INSERT INTO observations SELECT date, 4, employment FROM semiconductor WHERE employment IS NOT NULL;
INSERT INTO observations SELECT date, 5, other_export FROM semiconductor WHERE other_export IS NOT NULL;
INSERT INTO observations SELECT date, 6, weight FROM semiconductor WHERE weight IS NOT NULL;
INSERT INTO observations SELECT date, 7, capital_import FROM semiconductor WHERE capital_import IS NOT NULL;
INSERT INTO observations SELECT date, 8, capital_export FROM semiconductor WHERE capital_export IS NOT NULL;
INSERT INTO observations SELECT date, 9, production FROM semiconductor WHERE production IS NOT NULL;
CREATE VIEW monthly_summary AS SELECT m.month_date,m.year,m.month,
MAX(CASE WHEN o.indicator_id=1 THEN o.value END) AS producer_price_index,
MAX(CASE WHEN o.indicator_id=2 THEN o.value END) AS semiconductor_export_price_index,
MAX(CASE WHEN o.indicator_id=3 THEN o.value END) AS semiconductor_import_price_index,
MAX(CASE WHEN o.indicator_id=4 THEN o.value END) AS semiconductor_employment,
MAX(CASE WHEN o.indicator_id=5 THEN o.value END) AS export_price_excluding_semiconductors,
MAX(CASE WHEN o.indicator_id=6 THEN o.value END) AS relative_importance_weight,
MAX(CASE WHEN o.indicator_id=7 THEN o.value END) AS capital_goods_import_price_index,
MAX(CASE WHEN o.indicator_id=8 THEN o.value END) AS capital_goods_export_price_index,
MAX(CASE WHEN o.indicator_id=9 THEN o.value END) AS industrial_production_index
FROM months m LEFT JOIN observations o ON m.month_date=o.month_date GROUP BY m.month_date,m.year,m.month;
COMMIT;
SELECT COUNT(*) AS observations FROM observations;
PRAGMA foreign_key_check;
