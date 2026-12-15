-- Southside Roasters: business questions in SQL
-- Author: KJay
-- Database: data/southside.db (build it with: python tools/load_to_sqlite.py)
-- Rules: revenue = quantity * unit_price, Delivered orders only, de-duplicate order_items.

-- Q1. Data check: orders by status, and number of duplicate rows in order_items

-- Q1a. What statuses exist?
SELECT DISTINCT status FROM orders;

-- Q1b. How many orders per status?
SELECT status, COUNT(*) AS orders
FROM orders
GROUP BY status
ORDER BY COUNT(*) DESC;

-- Q1c. How many duplicate rows are in order_items?
SELECT
    (SELECT COUNT(*) FROM order_items)
  - (SELECT COUNT(*) FROM (SELECT DISTINCT * FROM order_items)) AS duplicate_rows;

-- Q2. Revenue by channel, with % of total


-- Q3. Revenue by month


-- Q4. Gross margin % by channel, before vs after 1 March 2026 (cost that applied on the order date)


-- Q5. Late delivery rate by courier (Online and Subscription, Delivered only)


-- Q6. Top 10 wholesale cafes by revenue, with rank, name and cumulative %


-- Q7. At-risk cafes: avg monthly revenue Sep-Nov 2026 down more than 40% vs May-Jul 2026


-- Q8. Subscription cancellations by month, and % "Delivery issues" before vs after 1 June 2026

