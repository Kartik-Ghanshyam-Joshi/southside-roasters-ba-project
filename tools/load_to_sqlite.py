"""Load every CSV in data/ into one SQLite database: data/southside.db

Run from the project folder:   python tools/load_to_sqlite.py
Then open data/southside.db in DB Browser for SQLite (free) or query it from Python.
Tables are loaded exactly as they are in the CSVs, messy data included: cleaning is your job.
"""
import sqlite3
from pathlib import Path
import pandas as pd

data = Path(__file__).resolve().parent.parent / "data"
con = sqlite3.connect(data / "southside.db")
for csv in sorted(data.glob("*.csv")):
    table = csv.stem
    df = pd.read_csv(csv)
    df.to_sql(table, con, if_exists="replace", index=False)
    print(f"Loaded {table:28} {len(df):>7,} rows")
con.close()
print("Done: data/southside.db")
