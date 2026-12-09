# Data quality log: customers_raw.csv

| # | Issue | Rows affected | How I found it | What I did | Why |
|---|---|---|---|---|---|
| 1 | Test account in customer list | 1 | Filtered customer_name for "TEST" | Removed the row | Not a real customer; it would distort counts |
| 2 | Mixed date formats (yyyy-mm-dd and dd/mm/yyyy) | 279 | Spotted in Power Query; counted with COUNTIF for "/" | Converted all to real dates with a DATE formula, formatted as yyyy-mm-dd | Dates must be in one format to sort, filter and calculate |
| 3 | State written inconsistently (e.g. "vic", "Victoria", "N.S.W.", extra spaces) | 207 rows; 15 spellings reduced to 7 states | Remove Duplicates on the state column to list every spelling | Built a state_map sheet and used XLOOKUP with TRIM | Consistent states are needed for grouping and reporting |
| 4 | Names with extra spaces or wrong capitals (e.g. "  HIROSHI WHITE") | 74 | Filtered and checked names by eye | Applied PROPER(TRIM()) and pasted as values | Clean names for reports and to help spot duplicates |
| 5 | Missing suburb | 47 | Filtered for (Blanks); counted with COUNTBLANK | Filled with "Unknown" instead of guessing | Suburb can't be worked out from other fields; "Unknown" keeps the rows and makes the gap visible in reports |
| 6 | Duplicate customers (same email, different ID or capitals) | 38 | Helper column LOWER(TRIM(email)), then COUNTIF | Removed duplicates, keeping the first record | Each customer should be counted once |

**Rows before:** 1,751 | **Rows after:** 1,712 (1,650 retail + 62 wholesale)

**Recommendation to stop this happening again:** Use dropdown lists for state, one fixed date format, and a check that blocks a new customer if their email already exists. Keep test accounts in a separate system, not in the live customer list.
