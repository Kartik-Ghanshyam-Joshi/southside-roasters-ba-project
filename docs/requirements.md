# Requirements: Southside Roasters analysis

**Author:** KJay | **Date:** 08/12/2026 | **Version:** 1.0

## 1. Problem statement
Southside Roasters is selling more coffee than ever, but less money is left at the end of each month. At the same time, customer complaints have increased and some large wholesale cafés may be ordering less. Management needs to understand what is causing this, and which actions would have the biggest financial impact, before the February board meeting.

## 2. Stakeholders
| Stakeholder | Role | What they care about | Decision they will make | Preferred format |
|---|---|---|---|---|
| Maria Costa | Founder & CEO | Profit, overall business health | Which 3 actions to take to the board in February | One-page summary with dollar figures |
| Daniel Nguyen | Operations Manager | Delivery reliability, keeping costs down, trustworthy data | Whether to keep ParcelNow, renegotiate with them, or switch back | Clear data comparing delivery performance before and after the switch |
| Priya Sharma | Head of Wholesale | Keeping key cafés ordering, and wholesale prices that are still profitable | Which at-risk cafés to contact first, and whether to review wholesale prices | A list of at-risk cafés with the revenue at stake for each |

## 3. Business questions
| # | Question | Stakeholder | Data needed | My hypothesis (before looking) | Answer (fill in later) |
|---|---|---|---|---|---|
| 1 | What is gross margin % by channel, and how did it change after the March 2026 cost rise? | Maria | orders, order_items, product_costs | Gross margin % fell after the March 2026 cost rise, most in wholesale, because wholesale prices were not raised. | |
| 2 | How did the late delivery rate change after the switch to ParcelNow in June 2026? | Dan | orders (promised_date, delivered_date, courier) | Late deliveries increased after the switch to ParcelNow, especially for regional and interstate customers. | |
| 3 | Did subscription cancellations increase, and what reasons do customers give? | Dan, Maria | subscriptions (cancel_date, cancel_reason) | Cancellations rose after June 2026, and more customers give "Delivery issues" as the reason. | |
| 4 | Which customer complaint themes grew, and did that follow the price rise (Jan) or the courier switch (Jun)? | Dan | customer_feedback | Delivery complaints grew most and started around June, so the courier is a bigger cause than the January price rise. | |
| 5 | Which wholesale cafés are ordering much less, and how much yearly revenue is at stake? | Priya | orders, order_items, customers_raw | A few large cafés have cut their orders since mid-2026; losing them would cost tens of thousands of dollars a year. | |
| 6 | Are 2024 wholesale prices still profitable after the cost rise, and what would a price increase be worth? | Priya, Maria | order_items, product_prices, product_costs | Wholesale prices are no longer profitable enough after the cost rise; a modest price increase would recover a large share of lost margin. | |
| 7 | How many duplicates, test records and errors are in the data, and can we trust the numbers? | Dan | customers_raw, order_items | There are some duplicates, test records and formatting errors, but after cleaning the data is reliable enough for decisions. | |

## 4. Success measures
- Maria presents 3 recommendations to the board, each with a dollar figure
- Dan gets a clear answer: keep, renegotiate or switch courier
- Priya gets a named list of at-risk cafés with revenue at stake

## 5. Assumptions
- Data is complete to 30 Nov 2026
- Customer email can be used to identify duplicate customers

## 6. Out of scope
- Cash flow and operating expenses (rent, wages)
- Forecasting 2027 sales

## 7. Clarifications
| Date | Asked | Question | Answer | Impact on analysis |
|---|---|---|---|---|
| 8 Dec | Maria | Does "less money" mean lower revenue, lower margin, or cash timing? | Revenue is up; less is left after supplier costs; noticed from autumn; cash timing is fine | Focus on gross margin by channel and product; compare before vs after Mar 2026; cash flow out of scope |
| 8 Dec | Dan | What are customers complaining about, and since when? | Mostly late or missing orders, some price complaints; inbox about twice as busy since around June; more from subscribers and customers outside Melbourne; ParcelNow claims an "industry standard" on-time rate | Compare late % and cancellations before vs after June; separate courier effect from January price rise; verify ParcelNow's claim with data |
