# Semiconductor Shortage SQL Analysis

## Project Overview
For this project, I chose to look at the semiconductor industry and how prices, employment and industrial production changed around the time of the chip shortage.

## Dataset
The dataset has 443 monthly records and 10 columns, covering January 1985 through November 2021. The original publisher and redistribution license have not been verified.

## SQL Queries
- Data_Cleaning.sql: formats dates, renames columns and handles missing values.
- Data_Exploration.sql: checks the number of records, missing values and duplicate dates.
- Data_Analysis.sql: uses 10 queries to compare prices, employment and production over time.

The main SQL functions used are COUNT, AVG, MIN, MAX, ROUND and GROUP BY.

## Key Findings
| Annual average | 2019 | 2020 | 2021 |
|---|---:|---:|---:|
| Producer price index | 55.34 | 54.77 | 54.59 |
| Export price index | 60.48 | 60.75 | 61.09 |
| Import price index | 58.38 | 56.88 | 57.00 |
| Employment (source units) | 375.98 | 370.17 | 372.24 |
| Broader industrial production | 98.77 | 93.01 | 97.92 |

Employment and broader industrial production went down in 2020 and started to recover in 2021. Export prices increased slightly, while producer prices went down. The data shows trends but does not prove the shortage caused these changes. The production index excludes semiconductors, and 2021 is missing December and some other observations.

## How to Run
Import Original_Data.csv into SQLite using DBeaver as semiconductor_raw with all columns set to TEXT. Run Data_Cleaning.sql, Data_Exploration.sql and Data_Analysis.sql in that order. Cleaned_Data.csv is also included.

## Testing
See SQL_Test_Results.md for the recorded validation results. Review and reproduce these results in SQLite before submission.

## Author
Ryan Cooper
