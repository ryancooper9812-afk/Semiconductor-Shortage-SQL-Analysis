-- 1. Annual producer price averages: identify long-term price trends.
SELECT year, ROUND(AVG(producer_price_index),2) AS avg_price FROM monthly_summary WHERE producer_price_index IS NOT NULL GROUP BY year ORDER BY year;
-- 2. Highest monthly producer prices: identify historical peaks.
SELECT month_date, producer_price_index FROM monthly_summary WHERE producer_price_index IS NOT NULL ORDER BY producer_price_index DESC, month_date LIMIT 10;
-- 3. Annual employment in whole people: track workforce changes.
SELECT year, CAST(ROUND(AVG(semiconductor_employment),0) AS INTEGER) AS avg_employment FROM monthly_summary WHERE semiconductor_employment IS NOT NULL GROUP BY year ORDER BY year;
-- 4. Compare import and export prices for months with both measurements.
SELECT year, ROUND(AVG(semiconductor_import_price_index),2) AS avg_import, ROUND(AVG(semiconductor_export_price_index),2) AS avg_export FROM monthly_summary WHERE semiconductor_import_price_index IS NOT NULL AND semiconductor_export_price_index IS NOT NULL GROUP BY year ORDER BY year;
-- 5. Compare conditions before and during the early shortage.
SELECT year, ROUND(AVG(producer_price_index),2) AS avg_price, CAST(ROUND(AVG(semiconductor_employment),0) AS INTEGER) AS avg_employment, ROUND(AVG(semiconductor_import_price_index),2) AS avg_import, ROUND(AVG(semiconductor_export_price_index),2) AS avg_export FROM monthly_summary WHERE year BETWEEN 2018 AND 2021 GROUP BY year ORDER BY year;
-- 6. Join three related tables to compare annual indicator averages and coverage.
SELECT m.year,i.indicator_name,ROUND(AVG(o.value),2) AS average_value,COUNT(*) AS measurements FROM observations o INNER JOIN months m ON o.month_date=m.month_date INNER JOIN indicators i ON o.indicator_id=i.indicator_id WHERE m.year BETWEEN 2019 AND 2021 GROUP BY m.year,i.indicator_name ORDER BY m.year,i.indicator_name;
-- 7. CTE: calculate producer price percentage change from 2019 to 2021.
WITH annual AS (SELECT year,AVG(producer_price_index) AS price FROM monthly_summary WHERE year IN (2019,2021) GROUP BY year) SELECT ROUND(100.0*(b.price-a.price)/NULLIF(a.price,0),2) AS pct_change FROM annual a CROSS JOIN annual b WHERE a.year=2019 AND b.year=2021;
-- 8. Subquery: find months with above-average producer prices.
SELECT month_date,producer_price_index FROM monthly_summary WHERE producer_price_index > (SELECT AVG(producer_price_index) FROM monthly_summary) ORDER BY producer_price_index DESC,month_date;
