-- Import the original CSV as semiconductor_raw (all TEXT).
DROP TABLE IF EXISTS semiconductor;
CREATE TABLE semiconductor AS
SELECT DISTINCT substr(DATE,7,4)||'-'||substr(DATE,4,2)||'-'||substr(DATE,1,2) AS date,
    CAST(NULLIF(NULLIF(TRIM("Producer Price Index(By  Industry in $)"), '.'), '') AS REAL) AS producer,
    CAST(NULLIF(NULLIF(TRIM("Export Price Index(End Use of semiconductors)"), '.'), '') AS REAL) AS export_price,
    CAST(NULLIF(NULLIF(TRIM("Import Price Index(in $ End Use of semiconductors)"), '.'), '') AS REAL) AS import_price,
    CAST(ROUND(1000 * CAST(NULLIF(NULLIF(TRIM("No. of employed peoples in semiconductor industry"), '.'), '') AS REAL), 0) AS INTEGER) AS employment,
    CAST(NULLIF(NULLIF(TRIM("Export Price Index (End use excluding without semiconductors)"), '.'), '') AS REAL) AS other_export,
    CAST(NULLIF(NULLIF(TRIM("Relative Importance Weights (Contribution to the Total Industrial Production Index % WISE)"), '.'), '') AS REAL) AS weight,
    CAST(NULLIF(NULLIF(TRIM("Import Price Index (End Use): Capital Goods, Excluding Computers, Peripherals, and Semiconductors"), '.'), '') AS REAL) AS capital_import,
    CAST(NULLIF(NULLIF(TRIM("Export Price Index(End Use): Capital Goods, Excluding Computers, Peripherals, and Semiconductors"), '.'), '') AS REAL) AS capital_export,
    CAST(NULLIF(NULLIF(TRIM("Industrial Production: Non-Energy Excluding Motor Vehicles & Parts, Computers, Communications Equipment, and Semiconductors"), '.'), '') AS REAL) AS production
FROM semiconductor_raw;
