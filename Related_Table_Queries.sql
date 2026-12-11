-- 1. Annual averages by indicator
SELECT substr(o.date,1,4) AS year, i.name, ROUND(AVG(o.value),2) AS average
FROM observations o JOIN indicators i ON o.indicator_id=i.indicator_id
WHERE o.date >= '2019-01-01' GROUP BY year,i.name ORDER BY year,i.name;
-- 2. Employment before and during shortage
SELECT substr(o.date,1,4) AS year, CAST(ROUND(AVG(o.value),0) AS INTEGER) AS employment
FROM observations o JOIN indicators i ON o.indicator_id=i.indicator_id
WHERE i.name='Employment' AND o.date >= '2019-01-01' GROUP BY year;
-- 3. Highest annual import price
SELECT substr(o.date,1,4) AS year, ROUND(AVG(o.value),2) AS average
FROM observations o JOIN indicators i ON o.indicator_id=i.indicator_id
WHERE i.name='Import price' GROUP BY year ORDER BY average DESC LIMIT 1;
-- 4. Price ranges
SELECT i.name, MIN(o.value) AS lowest, MAX(o.value) AS highest
FROM observations o JOIN indicators i ON o.indicator_id=i.indicator_id
WHERE i.indicator_id IN (1,2,3) GROUP BY i.name;
-- 5. Compare periods
SELECT i.name, CASE WHEN o.date < '2020-01-01' THEN 'Before 2020' ELSE '2020-2021' END AS period,
ROUND(AVG(o.value),2) AS average, COUNT(*) AS months
FROM observations o JOIN indicators i ON o.indicator_id=i.indicator_id
WHERE o.date >= '2015-01-01' GROUP BY i.name,period ORDER BY i.name,period;
