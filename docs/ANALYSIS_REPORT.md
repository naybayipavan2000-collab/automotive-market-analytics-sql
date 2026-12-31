# Automotive Market Analytics | Analysis report

## Objective
Analyze used-car inventory composition by vehicle year and fuel type, using 13 read-only business queries against `automotive_analytics_db.cardata`. The original used-car CSV is not bundled; independently verified original-data findings are therefore not claimed.

## Reproducible example
The fictional 12-row demo includes 4 records from 2020 (2 petrol, 1 diesel, 1 CNG). Petrol accounts for 50% of that year's demo records. Ten records fall in 2015–2023 inclusive. The demo has no year groups above 100 records, so the separate 274-row automated test covers the 50-, 100- and 101-record boundaries.

## Business interpretation
- Year grouping helps identify inventory segments before conducting further price or mileage analysis.
- Fuel counts should be compared within the same year and reconciled to the total record count.
- Count thresholds identify segments with sufficient observations for further analysis.
- Rows may not correspond to unique vehicles; counts do not establish demand, sales, market share or live inventory.

## Validation checklist
1. Confirm the source file, license and column definitions.
2. Inspect null values, year coverage and fuel labels.
3. Reconcile yearly fuel and total record counts.
4. Export aggregate results and document the source and date before drawing real-data conclusions.

## Next steps
Extend the analysis to price, mileage and brand if those fields are available. Future work can add relational joins, CTEs, window functions and Power BI.
