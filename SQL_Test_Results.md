# SQL execution testing

SQLite tests against supplied data:

| Test | Result |
|---|---|
| Cleaning transformation | Pass |
| Cleaned record count | 443 |
| Duplicate dates | 0 |
| Date range | 1985-01-01 to 2021-11-01 |
| Cleaned data comparison | Numeric values match |
| Exploration queries | 4/4 passed |
| Analysis queries | 10/10 passed |

Analysis result row counts in query order: 7, 3, 1, 3, 1, 36, 3, 3, 1, 2.

Tests were performed locally using SQLite, not through the DBeaver interface. Missing values remain NULL rather than zero. 2021 is incomplete.

## Final eight-query validation

Tested the supplied SQLite database after converting all 443 employment measurements from thousands to whole people in a separate copy. All eight statements in Final_Semiconductor_Analysis.sql executed successfully in local SQLite. Row counts in order: 37, 10, 37, 37, 4, 25, 1, 223. The CTE returned -1.36% producer price change. Integrity check: ok; foreign key violations: 0; duplicate observation keys: 0; NULL stored observations: 0; months: 443; indicators: 9; observations: 3489. There are 498 unavailable source measurements, excluded rather than imputed. DBeaver execution on the author's computer has not been independently verified.
