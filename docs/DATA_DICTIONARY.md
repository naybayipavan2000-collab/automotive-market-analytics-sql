# Data dictionary

## Analytical table: cardata

One row represents one record in the imported dataset. The presence of a unique vehicle identifier has not been established. The original CSV schema has not been reviewed.

| Column | Expected data type | Meaning | Quality check |
|---|---|---|---|
| year | INT | Vehicle year recorded in the source | Inspect missing and unexpected values; verify the source definition |
| fuel | VARCHAR | Fuel category recorded in the source | Inspect null, blank and inconsistent labels |

Other imported columns are preserved but are not required by the 13 analytical queries. The sample table's `record_id` is synthetic and not a claim about the original data.

## Measures

- **Total cars:** COUNT(*) of applicable records, not COUNT(DISTINCT vehicle).
- **Year-wise total:** grouped record counts by year.
- **Fuel segment total:** counts grouped by year and fuel.
- **High/low representation:** counts over 100, at most 100, and at most 50 per non-null year.
- **Range total:** number of rows with a year between 2015 and 2023, inclusive.

No selling price, revenue, market demand or real-time availability metric is inferred from these fields.
