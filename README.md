# Automotive Market Analytics | MySQL

**Portfolio project by Pavan Naybayi**

![MySQL 8](https://img.shields.io/badge/MySQL-8.0-00618A?style=flat-square&logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-13%20business%20queries-167D67?style=flat-square)
![Domain](https://img.shields.io/badge/Domain-Automotive-394B59?style=flat-square)

## Project overview

This project explores used-car records stored in the MySQL database `automotive_analytics_db` and table `cardata` to understand inventory composition by vehicle year and fuel type. It translates 13 dealership and management questions into reproducible MySQL queries, covering inventory volume, fuel distribution, year-level segmentation and targeted record retrieval.

The project is a self-directed analytics portfolio exercise, not an employer production system. Counts represent dataset **records**; they are not verified unique vehicles, sales transactions or current live inventory.

## Business objectives

- Measure the total number of car records and annual inventory distribution.
- Compare petrol, diesel and CNG records across model/manufacturing years.
- Identify years with high or low representation using count thresholds.
- Retrieve records within a selected year range for deeper analysis.

## Tools and SQL techniques

MySQL 8.0 | MySQL Workbench | SELECT | COUNT | WHERE | IN | BETWEEN | GROUP BY | HAVING | ORDER BY

The analytical workflow is deliberately read-only after an initial CSV import.

## Workflow

```mermaid
flowchart LR
  A[Used-car CSV] --> B[automotive_analytics_db / cardata]
  B --> C[Inspect columns and quality]
  C --> D[13 business queries]
  D --> E[Inventory and fuel insights]
  E --> F[Management interpretation]
```

## Reproducible results preview

The included **12-row synthetic demo** makes the project reproducible without redistributing the original used-car CSV. These example outputs are fictional, not market statistics.

| Metric | Demo result |
|---|---:|
| Total records | 12 |
| 2020 records | 4 |
| 2021 records | 1 |
| 2022 records | 1 |
| 2023 records | 2 |
| 2020 petrol records | 2 |
| 2020 diesel records | 1 |
| 2015–2023 records | 10 |

See the [year-wise output](results/demo_year_counts.csv), [fuel distribution output](results/demo_fuel_counts.csv), and [analysis report](docs/ANALYSIS_REPORT.md). The original dataset's numerical results are not independently verified; the raw source CSV is not included.

## Business questions

| Query | Objective |
|---|---|
| Q01–Q03 | Inspect all rows, count total records, count 2023 records |
| Q04–Q05 | Compare 2020–2022 and all years |
| Q06–Q08 | Count diesel, petrol and year-wise fuel groups |
| Q09–Q11 | Segment years by inventory count thresholds |
| Q12–Q13 | Count and retrieve records between 2015 and 2023 |

## Repository structure

| Path | Purpose |
|---|---|
| [sql/01_setup.sql](sql/01_setup.sql) | Create the project database |
| [sql/02_data_quality.sql](sql/02_data_quality.sql) | Inspect schema, missing values and fuel labels |
| [sql/03_business_analysis.sql](sql/03_business_analysis.sql) | All 13 refined business queries |
| [sql/demo_sample.sql](sql/demo_sample.sql) | Optional synthetic MySQL demonstration |
| [data/README.md](data/README.md) | Dataset import and attribution guidance |
| [docs/ANALYSIS_REPORT.md](docs/ANALYSIS_REPORT.md) | Findings and limitations |
| [docs/DATA_DICTIONARY.md](docs/DATA_DICTIONARY.md) | Required columns and definitions |
| [docs/VALIDATION.md](docs/VALIDATION.md) | Test scope, results and how to reproduce |
| [results/](results/) | Reproducible synthetic aggregate outputs |
| [tests/test_queries.py](tests/test_queries.py) | Automated logic checks on synthetic rows |

## Reproduce locally

1. Open MySQL Workbench and connect to MySQL 8.0.
2. Run `sql/01_setup.sql`.
3. Right-click the database schema, choose **Table Data Import Wizard**, and import your used-car CSV as a table named `cardata`. Ensure `year` is a numeric year and `fuel` is text. If `cardata` already exists, do not re-import or overwrite it.
4. Run `USE automotive_analytics_db;` then `sql/02_data_quality.sql`. Inspect the schema and quality results.
5. Run `sql/03_business_analysis.sql` and export aggregate result grids as CSV or screenshots.
6. Confirm results against your data before reporting findings.

No source dataset is redistributed. The dataset origin, license and version should be confirmed before redistributing the source. To run the synthetic demonstration, execute `sql/demo_sample.sql` once on a fresh schema, then run `sql/03_business_analysis.sql` with `automotive_sql_demo` selected. Its example outputs are not original dataset findings.

## Next steps

Extend this work to price and mileage segmentation if those fields are present. A later version may normalize reference tables and add JOINs, CTEs, window functions and a Power BI dashboard.
