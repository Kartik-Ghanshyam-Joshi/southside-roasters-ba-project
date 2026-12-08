# Module 1: Clean the customer list in Excel ⏱️ 60 min

**Skills employers ask for:** Excel, data quality, attention to detail, documentation.
Dan doesn't trust the customer list. Analysts spend a big part of their time making data trustworthy, and **documenting** what they changed.

## Setup
Open `data/customers_raw.csv` in Excel → **File > Save As** → `excel/customers_clean.xlsx` (Excel Workbook format). Keep a copy of the raw sheet untouched; work on a new sheet called `clean`.

## Tasks
Keep a **data quality log** as you go (copy [`templates/data_quality_log.md`](../templates/data_quality_log.md) to `docs/`). Every fix = one row: issue, how many rows, what you did, why.

1. **Test account:** find and remove it. (Filter `customer_name`.)
2. **Names:** remove extra spaces and fix capitals. Use `=PROPER(TRIM(B2))` in a helper column, then paste as values.
3. **States:** there are many spellings of 7 states. Build a small mapping table on a sheet called `state_map` (raw value → clean value) and use `=XLOOKUP(TRIM(F2), state_map!A:A, state_map!B:B)`.
   - Tip: **Data > Remove Duplicates** on a copy of the state column gives you every raw spelling.
4. **Dates:** most `signup_date` values are `2025-07-04` but some are `04/07/2025` (Australian day/month/year). Convert all to real Excel dates in one format.
   - Hint: `=IF(ISNUMBER(SEARCH("/",H2)), DATE(RIGHT(H2,4), MID(H2,4,2), LEFT(H2,2)), DATEVALUE(H2))`, then format as `yyyy-mm-dd`. Check a few rows by eye.
5. **Duplicates:** the same person can appear twice with different `customer_id`, different capitals in the email, or a trailing space. Make a helper column `=LOWER(TRIM(E2))`, then use **Data > Remove Duplicates** on that column. Before deleting, use `COUNTIF` to see how many there are and log them.
6. **Missing suburbs:** don't invent data. Fill with `Unknown` and log the count.
7. **Summary pivot:** **Insert > PivotTable**: customers by `state` (rows) and `customer_type` (columns). Add a second pivot: customers by `acquisition_channel`.
8. Save, then also export the clean sheet as `data/customers_clean.csv` (File > Save As > CSV UTF-8). You'll use it in SQL and Power BI.

## ✅ Checkpoint
| Check | Expected |
|---|---|
| Raw rows | 1,751 |
| Test accounts removed | 1 |
| Duplicate customers removed (same email) | 38 |
| **Clean customers** | **1,712** (1,650 retail + 62 wholesale) |
| Distinct raw state spellings → clean states | 15 → 7 |
| Dates in dd/mm/yyyy format fixed | 279 |
| Missing suburbs | 47 |

## 💾 Commit
```powershell
git add .
git commit -m "Clean customer list in Excel with data quality log"
git push
```

## 🎤 Interview practice
*"How do you make sure your data is accurate?"* Walk through your log: test account, 38 duplicates, 15 state spellings, mixed date formats, and why you didn't guess missing suburbs.
