# ☕ Southside Roasters: Business Analyst Project

> **Headline:** _TODO (Module 6): one sentence, e.g. "Revenue grew X% but gross margin fell from A% to B%; three changes are worth $Y a year."_

A hands-on Business Analyst project for a Melbourne specialty coffee roaster. Revenue was growing, but the founder couldn't see why there was less money at the end of each month. I took the work from **vague stakeholder emails** through to a **board recommendation**, using the tools Australian employers ask for most.

**Read the brief:** [BRIEF.md](BRIEF.md) | **Data:** [DATA_DICTIONARY.md](DATA_DICTIONARY.md)
*Southside Roasters is fictional; the data is synthetic but modelled on a real roastery's operations.*

## What I did
| # | Stage | Tools | Output | Status |
|---|---|---|---|---|
| 0 | Turned 3 stakeholder emails into requirements and testable questions | Markdown | [requirements](docs/requirements.md) | ⬜ |
| 1 | Cleaned the customer list and logged every fix | **Excel** (XLOOKUP, TRIM, pivots) | [data quality log](docs/data_quality_log.md) | ⬜ |
| 2 | Answered 8 business questions | **SQL** (joins, CTEs, window functions) | [queries.sql](sql/queries.sql) | ⬜ |
| 3 | Margin, courier and pricing analysis, plus a KPI automation | **Python** (pandas, matplotlib) | [notebook](notebooks/01_analysis.ipynb) | ⬜ |
| 4 | Classified 497 customer comments and checked AI accuracy against humans | **AI + Python** | [AI review](docs/ai_review.md) | ⬜ |
| 5 | One-page management dashboard | **Power BI** (Power Query, DAX) | [screenshot](reports/figures/dashboard.png) | ⬜ |
| 6 | Process maps and board recommendations | **draw.io**, writing | [memo](docs/recommendation_memo.md) | ⬜ |

_Change ⬜ to ✅ as you finish each module._

## Key findings
_TODO: 4 bullet points with numbers (margin, courier, cafés, customer feedback)._

![Margin squeeze](reports/figures/margin_squeeze.png)

## Recommendations
_TODO: your 3 recommendations, each with its annual dollar impact._

![Dashboard](reports/figures/dashboard.png)

## How to run
```bash
git clone https://github.com/Kartik-Ghanshyam-Joshi/southside-roasters-ba-project.git
cd southside-roasters-ba-project
pip install -r requirements.txt
python tools/load_to_sqlite.py      # builds data/southside.db for the SQL work
jupyter notebook
```

## Project structure
```
BRIEF.md, DATA_DICTIONARY.md   the scenario and the data
modules/      step-by-step tasks (M0 to M6), with hints and checkpoints
data/         raw CSVs (+ your cleaned customer file)
excel/        Excel cleaning workbook
sql/          queries.sql
notebooks/    Python analysis and AI feedback work
powerbi/      dashboard .pbix
docs/         requirements, data quality log, AI review, process maps, memo
templates/    blank templates for the docs
```

---
Built by **KJay (Kartik Joshi)**, Master of Business Analytics (AI), Deakin University. [GitHub profile](https://github.com/Kartik-Ghanshyam-Joshi)
