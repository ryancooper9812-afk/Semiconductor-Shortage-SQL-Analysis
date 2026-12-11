# Semiconductor Shortage: SQL Analysis

## Objective
Analyze semiconductor prices, employment and broader industrial production before and during the early shortage.

## Dataset
443 monthly records, January 1985–November 2021, 10 columns. Source: supplied Semiconductor shortage affects.csv. Original publisher and redistribution license are unverified.

## Tools
SQLite, DBeaver and GitHub.

## Workflow
Import Original_Data.csv as semiconductor_raw with all columns as TEXT. Run Data_Cleaning.sql, Data_Exploration.sql and Data_Analysis.sql in order.

## Key findings
| Annual average | 2019 | 2020 | 2021 |
|---|---:|---:|---:|
| Producer price index | 55.34 | 54.77 | 54.59 |
| Semiconductor export price index | 60.48 | 60.75 | 61.09 |
| Semiconductor import price index | 58.38 | 56.88 | 57.00 |
| Employment (source units) | 375.98 | 370.17 | 372.24 |
| Broader industrial production | 98.77 | 93.01 | 97.92 |

Employment and broader production fell in 2020 and partially recovered in 2021. Export prices rose while producer prices declined slightly. These are descriptive trends, not proof of causation. 2021 is incomplete; some observations are missing. The broader production index excludes semiconductors.

## Author
Ryan Cooper

## Dataset files and validation
- Original_Data.csv: supplied data, with line endings normalized.
- Cleaned_Data.csv: ISO dates, short column names and blank missing values.
- SQLite validation: 443 records retained, no duplicate dates, dates 1985-01-01 through 2021-11-01. Cleaning transformation, four exploration queries and ten analytical queries executed successfully in SQLite. The local cleaned CSV matched the SQL cleaning output numerically.
- Producer price index change from 2019 to 2021: -1.36%. Highest annual average import index: 1989 (162.4). Historical producer price range: 53.8–105.7.
- Original publisher and redistribution license remain unverified; datasets included at project owner's request.
