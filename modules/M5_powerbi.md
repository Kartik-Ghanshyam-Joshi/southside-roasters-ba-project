# Module 5: Management dashboard in Power BI ⏱️ 60 to 90 min

**Skills employers ask for:** Power BI (named in about half of analyst ads), dashboards, data modelling.

Install **Power BI Desktop** (free, Microsoft Store). Save your file as `powerbi/southside_dashboard.pbix`.

## Tasks
1. **Get data → Text/CSV:** load `orders.csv`, `order_items.csv`, `products.csv`, `customers_clean.csv` (from Module 1), `subscriptions.csv`.
2. **Power Query (Transform data):**
   - `order_items`: **Remove Duplicates** (select all columns)
   - `orders`: filter out `status = Test`
   - Add a column to `order_items`: `revenue = [quantity] * [unit_price]`
3. **Model view:** create relationships: `order_items[order_id] → orders[order_id]`, `order_items[product_id] → products[product_id]`, `orders[customer_id] → customers_clean[customer_id]`.
   Add a **date table**: Modelling > New table: `Date = CALENDAR(DATE(2025,7,1), DATE(2026,11,30))`, add `Month = FORMAT([Date],"yyyy-mm")`, and relate it to `orders[order_date]`.
4. **DAX measures** (Modelling > New measure):
   ```
   Revenue = CALCULATE(SUM(order_items[revenue]), orders[status] = "Delivered")
   Late % = DIVIDE(
       CALCULATE(COUNTROWS(orders), orders[delivered_date] > orders[promised_date], orders[channel] <> "Wholesale", orders[status] = "Delivered"),
       CALCULATE(COUNTROWS(orders), orders[channel] <> "Wholesale", orders[status] = "Delivered"))
   ```
   Write these yourself: **Orders**, **Average order value**, **Cancellations** (count of `subscriptions[cancel_date]`).
   Stretch: **Gross margin %** (needs cost per sale; hint: add a cost column in Power Query, or import the cost-matched table you built in Python).
5. **One page, built for Maria:**
   - Top row: 4 KPI cards (Revenue, Orders, Late %, Cancellations)
   - Line/column chart: Revenue by month
   - Line chart: Late % by month
   - Bar chart: Revenue by channel
   - Table: top 10 wholesale cafés
   - Slicer: channel
   - A title that states the main message, not "Dashboard"
6. **Export:** File > Export > PDF, and take a screenshot → `reports/figures/dashboard.png`. Recruiters won't open a .pbix, but they will look at a picture.

## ✅ Checkpoint
- Revenue card (no filters) ≈ **$2.40M**; filter Wholesale ≈ **$1.79M**
- Late % line jumps in **June 2026** from ~7% to ~24%
- Revenue card matches your SQL Q2 answer. If not, check duplicates and the Test/Refunded filter

## 💾 Commit
```powershell
git add .
git commit -m "Power BI management dashboard"
git push
```

## 🎤 Interview practice
*"Walk me through a dashboard you built."* Explain who it's for (Maria), what decision it supports, and why each chart is there.
