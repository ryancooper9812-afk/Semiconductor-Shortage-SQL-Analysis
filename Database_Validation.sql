-- Run against the final relational database.
SELECT COUNT(*) AS months FROM months;
SELECT COUNT(*) AS indicators FROM indicators;
SELECT COUNT(*) AS observations FROM observations;
SELECT month_date,indicator_id,COUNT(*) AS copies FROM observations GROUP BY month_date,indicator_id HAVING COUNT(*)>1;
SELECT COUNT(*) AS missing_stored_values FROM observations WHERE value IS NULL;
SELECT (SELECT COUNT(*) FROM months)*(SELECT COUNT(*) FROM indicators)-(SELECT COUNT(*) FROM observations) AS unavailable_source_measurements;
PRAGMA foreign_key_check;
PRAGMA integrity_check;
