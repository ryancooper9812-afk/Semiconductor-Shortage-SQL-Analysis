# Semiconductor Shortage SQL Analysis

## Project goal
I wanted to understand how semiconductor prices, employment and trade indicators changed before and during the early COVID-19 chip shortage. SQL helps turn raw data into useful information by filtering, grouping and joining records.

## Dataset
The supplied CSV contains 443 monthly records from January 1985 through November 2021 and nine economic indicators. 00_Original_Data.csv preserves the source; Cleaned_Data.csv contains cleaned dates and numeric values.
Original dataset source (provided by the project author): [Semiconductor Shortages (1985–2021), ramjasmaurya, Kaggle](https://www.kaggle.com/datasets/ramjasmaurya/semiconductor-shortages19852021). The original download and license have not been independently checked.

## Database structure
The final relational design uses three tables:
- months: month_date (primary key), year, month.
- indicators: indicator_id (primary key), indicator_name, source_column.
- observations: month_date and indicator_id (composite primary key and foreign keys), value.
Both parent tables have one-to-many relationships with observations. monthly_summary is a view for convenient analysis.

There are 443 dates, 9 indicators and 3,489 available measurements. The 498 unavailable source measurements are omitted from observations rather than invented or replaced with zeros. The raw and cleaned staging tables retain missing source values; the summary view shows NULL for unavailable measurements. Employment is converted from thousands to whole people in the final build. Price and production indexes retain their original scales.

## How to run in DBeaver
1. Create a new SQLite database connection and file.
2. Import 00_Original_Data.csv as semiconductor_raw with all columns TEXT, using the CSV header.
3. Run Data_Cleaning.sql to create semiconductor.
4. Run Data_Exploration.sql to inspect the staging data.
5. Run Database_Creation.sql to create and populate the three related tables and view.
6. Run Database_Validation.sql to check counts, duplicates, missing stored values, foreign keys and integrity.
7. Run Final_Semiconductor_Analysis.sql (Alt+X for the full script, Ctrl+Enter for individual statements).
Data_Analysis.sql contains additional queries against the cleaned staging table. Related_Table_Queries.sql contains additional relational queries. Use a fresh database for the final build. The earlier downloaded SQLite file stored employment in thousands; rebuild it using these scripts to obtain whole people counts.

## Query purposes and insights
| Query | Purpose | Insight |
|---|---|---|
| 1 | Annual producer price averages | Producer prices declined between 2019 and 2021. |
| 2 | Top ten monthly producer prices | The highest monthly index was 105.7 in April 1993. |
| 3 | Annual employment | Employment fell in 2020 and partially recovered in 2021. |
| 4 | Import/export price comparison | During 2019–2021 export averages rose while import averages fell and partially recovered. |
| 5 | Compare 2018–2021 | Employment and price indicators moved differently during the early shortage. |
| 6 | INNER JOIN across three tables | Broader production fell from 98.77 in 2019 to 93.01 in 2020, then recovered to 97.92 in 2021. |
| 7 | CTE for producer price percentage change | The 2019–2021 change was negative, approximately 1.4%. |
| 8 | Above-average prices using a subquery | 223 months exceeded the historical producer price average of approximately 80.79. |

## Key findings
| Annual average | 2019 | 2020 | 2021 |
|---|---:|---:|---:|
| Producer price index | 55.34 | 54.77 | 54.59 |
| Export price index | 60.48 | 60.75 | 61.09 |
| Import price index | 58.38 | 56.88 | 57.00 |
| Employment (people, approximate) | 375,975 | 370,167 | 372,236 |
| Broader industrial production | 98.77 | 93.01 | 97.92 |

Employment and broader industrial production fell in 2020 and partially recovered in 2021. Export prices increased slightly, while import prices fell and then partially recovered. I expected producer prices to rise during the shortage, so the decline was unexpected. This shows why it is important to analyze the data instead of relying on assumptions.

These results answer my original question by showing how different industry indicators changed during the early shortage. They do not prove that the shortage caused the changes. The broader production index excludes semiconductors and other specified industries. The dataset ends in November 2021, and some measurements are missing.

## Validation
Earlier local SQLite tests are documented in SQL_Test_Results.md. The final build includes Database_Validation.sql for reproducible checks. Run the final scripts in DBeaver to confirm the results before submission.


