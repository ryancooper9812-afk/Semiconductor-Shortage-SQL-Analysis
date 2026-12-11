-- 1. Annual producer prices
SELECT substr(date,1,4) AS year, ROUND(AVG(producer),2) AS avg_price FROM semiconductor WHERE date >= '2015-01-01' GROUP BY year ORDER BY year;
-- 2. Employment during the early shortage
SELECT substr(date,1,4) AS year, ROUND(AVG(employment),2) AS avg_employment FROM semiconductor WHERE date >= '2019-01-01' GROUP BY year;
-- 3. Highest annual import price
SELECT substr(date,1,4) AS year, ROUND(AVG(import_price),2) AS avg_import FROM semiconductor GROUP BY year HAVING COUNT(import_price)>0 ORDER BY avg_import DESC LIMIT 1;
-- 4. Export prices during COVID
SELECT substr(date,1,4) AS year, ROUND(AVG(export_price),2) AS avg_export FROM semiconductor WHERE date >= '2019-01-01' GROUP BY year;
-- 5. Producer price change
WITH annual AS (SELECT substr(date,1,4) AS year, AVG(producer) AS price FROM semiconductor GROUP BY year)
SELECT ROUND(100.0*(b.price-a.price)/NULLIF(a.price,0),2) AS pct_change FROM annual a CROSS JOIN annual b WHERE a.year='2019' AND b.year='2021';
-- 6. Employment changes
WITH annual AS (SELECT substr(date,1,4) AS year, AVG(employment) AS jobs FROM semiconductor GROUP BY year), changes AS (SELECT year, jobs-LAG(jobs) OVER (ORDER BY year) AS change FROM annual) SELECT year, ROUND(change,2) AS change FROM changes WHERE change IS NOT NULL ORDER BY ABS(change) DESC;
-- 7. Compare import price indexes
SELECT substr(date,1,4) AS year, ROUND(AVG(import_price),2) AS semiconductor_import, ROUND(AVG(capital_import),2) AS capital_goods_import FROM semiconductor WHERE date >= '2019-01-01' GROUP BY year;
-- 8. Broader production (excludes semiconductors)
SELECT substr(date,1,4) AS year, ROUND(AVG(production),2) AS avg_production FROM semiconductor WHERE date >= '2019-01-01' GROUP BY year;
-- 9. Historical price range
SELECT MIN(producer) AS lowest, MAX(producer) AS highest FROM semiconductor;
-- 10. Compare pre-shortage and early shortage periods
SELECT CASE WHEN date < '2020-01-01' THEN 'Before 2020' ELSE '2020-2021' END AS period, COUNT(*) AS months, ROUND(AVG(producer),2) AS avg_producer, ROUND(AVG(employment),2) AS avg_employment FROM semiconductor WHERE date >= '2015-01-01' GROUP BY period;
