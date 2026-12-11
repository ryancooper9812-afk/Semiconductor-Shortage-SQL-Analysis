# Semiconductor Shortage SQL Analysis

## Project Overview
For this project, I chose to look at the semiconductor industry and how prices, employment and industrial production changed around the time of the chip shortage.

## Dataset
The dataset has 443 monthly records and 10 columns, covering January 1985 through November 2021. The original publisher and redistribution license have not been verified.

## Database Structure
The final database has two related tables: indicators (9 indicator types) and observations (3,489 recorded values). indicator_id is the primary key in indicators and a foreign key in observations. The observations table uses date and indicator_id together as its primary key. Missing source measurements are excluded from observations rather than replaced with zeros. The raw table preserves source values. Employment is converted from thousands to full people counts (for example, 670.8 becomes 670800). Missing measurements remain NULL in the cleaned table and are excluded from observations.

## SQL Queries
- Data_Cleaning.sql: formats dates, renames columns and handles missing values.
- Data_Exploration.sql: checks the number of records, missing values and duplicate dates.
- Data_Analysis.sql: uses 10 queries to compare prices, employment and production over time.

- Database_Creation.sql: creates the related tables.
- Related_Table_Queries.sql: joins the tables to calculate annual averages, compare employment, find the highest annual import price, compare price ranges and compare periods before and during the shortage.

The main SQL functions used are COUNT, AVG, MIN, MAX, ROUND and GROUP BY.

## Key Findings
| Annual average | 2019 | 2020 | 2021 |
|---|---:|---:|---:|
| Producer price index | 55.34 | 54.77 | 54.59 |
| Export price index | 60.48 | 60.75 | 61.09 |
| Import price index | 58.38 | 56.88 | 57.00 |
| Employment (people) | 375,980 | 370,170 | 372,240 |
| Broader industrial production | 98.77 | 93.01 | 97.92 |

Employment and broader industrial production went down in 2020 and started to recover in 2021. Export prices increased slightly, while producer prices went down. The data shows trends but does not prove the shortage caused these changes. The production index excludes semiconductors, and 2021 is missing December and some other observations.

The highest annual average import price index was 162.4 in 1989. The producer price index ranged from 53.8 to 105.7. Average producer prices were 56.77 in 2015–2019 and 54.68 in 2020–2021. Average export prices increased from 60.24 to 60.90 across those periods.

## How to Run
Import Original_Data.csv into SQLite using DBeaver as semiconductor_raw with all columns set to TEXT. Run Data_Cleaning.sql, Data_Exploration.sql and Data_Analysis.sql in that order, then run Database_Creation.sql and Related_Table_Queries.sql. Cleaned_Data.csv is also included, with employment expressed as full integer counts. Do not multiply those cleaned CSV employment values by 1,000 again.

## Data Units
Employment is stored as whole people, not thousands. Price and production indexes retain their original scales. Some source measurements are missing and have not been invented.

## Testing
See SQL_Test_Results.md for the recorded validation results. Local SQLite checks on the cleaned CSV confirmed 3,489 non-null observations and no foreign key violations. Reproduce the full workflow in DBeaver before submission.

## Author
Ryan Cooper
