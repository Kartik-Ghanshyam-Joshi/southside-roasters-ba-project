# Module 3: Analysis and automation in Python ⏱️ 60 to 90 min

**Skills employers ask for:** Python (pandas), data visualisation, commercial acumen, automation.
SQL told you *what* happened. Now use Python to show it clearly, put dollars on it, and test "what if" scenarios.

Open [`notebooks/01_analysis.ipynb`](../notebooks/01_analysis.ipynb). It has the questions and section headings only; **you write the code**. Save every chart to `reports/figures/`.

## Tasks
1. **Load and prepare.** Read the CSVs with pandas, drop duplicate item rows, keep Delivered orders, and attach the correct unit cost to each sale.
   <details><summary>Hint</summary><code>pd.merge_asof(sales.sort_values("order_date"), costs.sort_values("effective_from"), left_on="order_date", right_on="effective_from", by="product_id")</code> matches each sale to the latest cost on or before its date. Convert dates with <code>pd.to_datetime</code> first.</details>

2. **Chart 1: the margin squeeze.** Monthly revenue (bars) and gross margin % (line) on one chart. Mark 1 March 2026 with a vertical line. Title must state the insight.
   <details><summary>Hint</summary><code>ax2 = ax.twinx()</code> gives you a second y-axis for the margin line.</details>

3. **Chart 2: the courier problem.** Monthly late-delivery % (line) and monthly subscription cancellations (bars). Mark 1 June 2026.

4. **Wholesale price scenario.** Using wholesale sales from **March to November 2026**, annualise the revenue and calculate the wholesale gross margin and extra gross profit per year if wholesale prices rose 5%, 10%, 15% (assume cafés buy the same volume). Put it in a small table.
   <details><summary>Hint</summary>New margin = 1 − cost ÷ (revenue × (1 + rise)). Cost stays the same.</details>

5. **Courier trade-off.** ParcelNow saves **$1.80 per parcel**. Estimate:
   - Savings per year = parcels per month since June × 12 × $1.80
   - Cost per year = *extra* subscription cancellations per month (compare monthly cancellations after June with before) × average monthly revenue per subscriber × subscription gross margin × 12
   - Is the switch worth it? Write 2 sentences, and state your assumptions.

6. **Automate it.** Write a function `kpi_summary(month)` that returns a dictionary for any month: revenue, gross margin %, late delivery %, cancellations, and top 3 products. Test it on `"2026-11"`. This is how analysts replace the owner's "Sunday night spreadsheet".

## ✅ Checkpoint
| Task | Expected (small differences are fine) |
|---|---|
| Chart 1 | Margin ~46% until Feb 2026, drops to ~37 to 39% from March while revenue keeps rising |
| Chart 2 | Late % jumps from ~7% to ~24% in June; cancellations climb from ~11 to 25 to 33 a month |
| Wholesale scenario | Annualised wholesale revenue ≈ **$1.27M**. A **10%** rise → margin ~27% → **~34%**, about **$127k** extra gross profit a year |
| Courier trade-off | Savings ≈ **$23k a year**. Lost gross profit from extra cancellations is roughly **double that or more**. The "saving" costs money |
| `kpi_summary("2026-11")` | Revenue ≈ $143.9k |

## 💾 Commit
```powershell
git add .
git commit -m "Python analysis: margin squeeze, courier trade-off, pricing scenario, KPI function"
git push
```

## 🎤 Interview practice
*"Tell me about a time your analysis changed a decision."* The courier switch looked like a $23k saving, but your analysis showed it was costing more in lost subscribers.
