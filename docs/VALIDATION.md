# Validation

**Status:** All 13 read-only query logic checks passed using a synthetic 274-row database and Python's SQLite engine. MySQL 8.0 and the original CSV were not available in the packaging environment. No claim is made that the original results or MySQL import have been independently reproduced.

## Coverage

- All 13 query statements execute against the test schema.
- Exact 50-, 100- and 101-record threshold boundaries.
- Correct filter and grouping of selected fuel types.
- Inclusive 2015 and 2023 boundaries, excluding 2014 and 2024.
- Aggregate values and record sets checked against expected results.

Run locally from the repository root:

```bash
python tests/test_queries.py
```

The separately included MySQL synthetic demo can be run once in a fresh demo schema, then followed by the analytical script. Its data and output are fictional and intentionally different from the original exercise.

### Test output

```text
PASS Q01
PASS Q02
PASS Q03
PASS Q04
PASS Q05
PASS Q06
PASS Q07
PASS Q08
PASS Q09
PASS Q10
PASS Q11
PASS Q12
PASS Q13
13/13 query logic checks passed on 274 synthetic records.
```

Re-run the actual scripts in MySQL Workbench using your imported dataset before sharing real analysis results.
