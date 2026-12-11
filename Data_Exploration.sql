SELECT * FROM semiconductor LIMIT 10;
SELECT COUNT(*) AS total_rows, MIN(date) AS first_date, MAX(date) AS last_date FROM semiconductor;
SELECT date, COUNT(*) AS records FROM semiconductor GROUP BY date HAVING COUNT(*) > 1;
SELECT COUNT(*)-COUNT(producer) AS missing_producer,
       COUNT(*)-COUNT(export_price) AS missing_export_price,
       COUNT(*)-COUNT(import_price) AS missing_import_price,
       COUNT(*)-COUNT(employment) AS missing_employment,
       COUNT(*)-COUNT(other_export) AS missing_other_export,
       COUNT(*)-COUNT(weight) AS missing_weight,
       COUNT(*)-COUNT(capital_import) AS missing_capital_import,
       COUNT(*)-COUNT(capital_export) AS missing_capital_export,
       COUNT(*)-COUNT(production) AS missing_production FROM semiconductor;
