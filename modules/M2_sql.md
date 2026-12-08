# Module 2: Answer the business questions in SQL ⏱️ 60 to 90 min

**Skills employers ask for:** SQL (the most-requested technical skill for analysts), joins, CTEs, window functions.

## Setup (5 min)
```powershell
cd ~\Documents\projects\southside-roasters-ba-project
python tools/load_to_sqlite.py
```
This creates `data/southside.db`. Download **DB Browser for SQLite** (free, sqlitebrowser.org), open the database, and use the **Execute SQL** tab. Write every query into [`sql/queries.sql`](../sql/queries.sql) under its question.

## Rules for clean numbers (apply to every revenue query)
- **Revenue = quantity × unit_price**, only for orders with `status = 'Delivered'`
- `order_items` has duplicate rows: use `SELECT DISTINCT * FROM order_items` (tip: put this in a CTE called `items` once and reuse it)

## The questions
Write the SQL yourself. Hints are hidden; try first.

**Q1. Data check.** How many orders are there by `status`? How many exact duplicate rows are in `order_items`?
<details><summary>Hint</summary>Duplicates = <code>COUNT(*)</code> of the table minus <code>COUNT(*)</code> of <code>(SELECT DISTINCT * FROM order_items)</code>.</details>

**Q2. Revenue by channel**, with each channel's % of total.
<details><summary>Hint</summary>Join orders to items. For the %, use a window function: <code>100.0 * SUM(revenue) / SUM(SUM(revenue)) OVER ()</code>.</details>

**Q3. Revenue by month.** Is the business growing?
<details><summary>Hint</summary>SQLite stores dates as text: <code>substr(order_date, 1, 7)</code> gives <code>2026-03</code>.</details>

**Q4. Gross margin % by channel, before vs after 1 March 2026.** (The hardest one. Take your time.)
Gross margin % = 1 − (cost ÷ revenue). Cost = quantity × the `unit_cost` **that applied on the order date**.
<details><summary>Hint</summary>

Join `product_costs` on product, then keep only the cost row whose <code>effective_from</code> is the latest one on or before the order date:
```sql
JOIN product_costs c ON c.product_id = s.product_id
 AND c.effective_from = (SELECT MAX(effective_from) FROM product_costs c2
                         WHERE c2.product_id = s.product_id AND c2.effective_from <= s.order_date)
```
Then group by channel and a <code>CASE WHEN order_date &lt; '2026-03-01' THEN 'before' ELSE 'after' END</code>.
</details>

**Q5. Late delivery rate by courier** (Online and Subscription orders only, Delivered only).
<details><summary>Hint</summary>In SQLite, <code>AVG(delivered_date > promised_date)</code> gives the share that were late, because a TRUE comparison counts as 1.</details>

**Q6. Top 10 wholesale cafés by revenue**, with rank and cumulative % of all wholesale revenue. Join `customers_raw` to show café names.
<details><summary>Hint</summary><code>RANK() OVER (ORDER BY rev DESC)</code> and <code>SUM(rev) OVER (ORDER BY rev DESC) / SUM(rev) OVER ()</code>.</details>

**Q7. At-risk cafés:** which wholesale cafés' average monthly revenue in **Sep to Nov 2026** fell by more than 40% compared with **May to Jul 2026**?
<details><summary>Hint</summary>CTE 1: revenue per café per month. CTE 2: average for each period using <code>AVG(CASE WHEN month BETWEEN '2026-05' AND '2026-07' THEN rev END)</code>. Then filter <code>WHERE after_avg &lt; 0.6 * before_avg</code>.</details>

**Q8. Subscription cancellations by month**, and the % of cancellations with reason `Delivery issues` before vs after 1 June 2026.

## ✅ Checkpoint
| Q | Expected answer |
|---|---|
| Q1 | 18,427 Delivered, 324 Refunded, 12 Test; 25 duplicate item rows |
| Q2 | Wholesale $1.79M (74.7%), Subscription $0.40M (16.8%), Online $0.20M (8.5%). Total $2.40M |
| Q3 | Grows from ~$102k (Jul 2025) to ~$150k+ per month in 2026 |
| Q4 | Overall 46.1% → 37.9%. **Wholesale 40.6% → 27.3%**; Subscription 69.7% → 64.1%; Online 65.6% → 61.0% |
| Q5 | FastPost **6.9%** late, ParcelNow **24.0%** late |
| Q6 | Top 10 cafés = 35.0% of wholesale revenue. #1 is Good Kitchen (W201) |
| Q7 | 3 cafés: **Wild Cafe (W202, #2 customer)**, **Brew Coffee Co (W204)**, **Brew House (W207)**, each down ~54 to 58% |
| Q8 | Cancellations rise from ~11/month to 25 to 33/month after June. Delivery issues: **37.5% → 55.6%** of cancellations |

## 💾 Commit
```powershell
git add sql/queries.sql
git commit -m "Answer 8 business questions in SQL"
git push
```
(Don't commit `southside.db`; it's in `.gitignore` because anyone can rebuild it.)

## 🎤 Interview practice
*"Explain a complex query you've written."* Use Q4: you had to match each sale to the cost that applied **on that day**, otherwise margins before March would be wrong.
