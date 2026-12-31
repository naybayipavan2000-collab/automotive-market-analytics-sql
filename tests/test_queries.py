# Standard-library SQLite compatibility test of the 13 read-only queries.
# Uses synthetic data, not the original CarDekho file.
from pathlib import Path
from collections import Counter
import sqlite3
import re

sql_path = Path(__file__).resolve().parents[1] / "sql" / "03_business_analysis.sql"
sql = re.sub(r"--[^\n]*", "", sql_path.read_text(encoding="utf-8"))
queries = [q.strip() for q in sql.split(";") if q.strip()]
assert len(queries) == 13

# Include exact 50 and 100 thresholds and a 101-row year.
groups = [(2014, "Petrol", 2), (2015, "Diesel", 50),
          (2019, "Petrol", 100), (2020, "Petrol", 55),
          (2020, "Diesel", 40), (2020, "CNG", 6),
          (2021, "Petrol", 7), (2022, "Diesel", 7),
          (2023, "CNG", 6), (2024, "Electric", 1)]
rows = [(year, fuel) for year, fuel, count in groups for _ in range(count)]
db = sqlite3.connect(":memory:")
db.execute("CREATE TABLE cardata (record_id INTEGER PRIMARY KEY, year INT, fuel TEXT)")
db.executemany("INSERT INTO cardata(year,fuel) VALUES (?,?)", rows)
result = [db.execute(q).fetchall() for q in queries]
all_rows = [(i, year, fuel) for i, (year, fuel) in enumerate(rows, start=1)]
year_counts = Counter(year for year, _ in rows)
fuel_counts = Counter((year, fuel) for year, fuel in rows if fuel in ("Petrol", "Diesel", "CNG"))

assert set(result[0]) == set(all_rows)                          # Q01
assert result[1] == [(274,)]                                  # Q02
assert result[2] == [(6,)]                                    # Q03
assert result[3] == [(2020,101),(2021,7),(2022,7)]             # Q04
assert result[4] == sorted(year_counts.items())              # Q05
assert result[5] == [(40,)]                                   # Q06
assert result[6] == [(55,)]                                   # Q07
assert result[7] == sorted((y,f,c) for (y,f),c in fuel_counts.items()) # Q08
assert result[8] == [(2020,101)]                             # Q09
assert result[9] == sorted((y,c) for y,c in year_counts.items() if c <= 100) # Q10
assert result[10] == sorted((y,c) for y,c in year_counts.items() if c <= 50) # Q11
assert result[11] == [(271,)]                                # Q12
assert set(result[12]) == {r for r in all_rows if 2015 <= r[1] <= 2023} # Q13

for i in range(1,14):
    print(f"PASS Q{i:02d}")
print("13/13 query logic checks passed on 274 synthetic records.")
db.close()
