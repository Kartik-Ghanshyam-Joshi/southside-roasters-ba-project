# Data dictionary

All files are in `data/`. Period covered: **1 July 2025 to 30 November 2026**. All prices in AUD, excluding GST.

## customers_raw.csv (messy on purpose, cleaned in Module 1)
| Column | Description |
|---|---|
| customer_id | `C…` = retail customer, `W…` = wholesale café |
| customer_name | Person or café name (inconsistent spacing and capitals) |
| customer_type | Retail or Wholesale |
| email | Contact email (the most reliable way to spot duplicates) |
| suburb, state | Location (state written several different ways, some suburbs missing) |
| signup_date | Date they became a customer (two different date formats) |
| acquisition_channel | How they found us |

## products.csv
| Column | Description |
|---|---|
| product_id | P01 to P18 |
| product_name, category | Blend, Single Origin, Cold Brew, Accessories, Equipment, Gift |
| size_g | Bag size in grams (0 = not coffee) |
| retail_price, wholesale_price | **Original** list prices. Use `product_prices.csv` for price changes |

## product_prices.csv and product_costs.csv
Price and cost **history**. Each row applies from `effective_from` until the next row for the same product.
- `product_costs.csv` → `unit_cost` = what one unit costs us to make (beans, roasting, packaging)

## orders.csv
| Column | Description |
|---|---|
| order_id | Unique order |
| customer_id | Links to customers |
| order_date | Date ordered |
| channel | Online, Subscription or Wholesale |
| courier | FastPost, ParcelNow, or Own van (wholesale) |
| promised_date | Date we promised delivery |
| delivered_date | Actual delivery date. **Late = delivered after promised** |
| status | Delivered, Refunded, or **Test** (exclude Test, and exclude Refunded from revenue) |

## order_items.csv
One row per product per order. **Revenue = quantity × unit_price.** `unit_price` is the price actually charged on that day. Contains a few exact duplicate rows (a known system bug).

## subscriptions.csv
| Column | Description |
|---|---|
| subscription_id, customer_id, product_id | |
| frequency | Weekly, Fortnightly, Monthly |
| start_date | Subscription start |
| cancel_date, cancel_reason | Blank if still active |

## customer_feedback.csv
Post-delivery survey: `rating` (1 to 5) and a free-text `comment`, linked to an order.

## feedback_labelled_sample.csv
60 comments with a `human_label` theme, tagged by the customer service team. Use it to **check** how accurate your AI or rule-based classification is (Module 4).
