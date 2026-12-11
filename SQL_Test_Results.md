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
