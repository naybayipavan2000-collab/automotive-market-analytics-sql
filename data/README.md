# Dataset

The analysis uses the MySQL database `automotive_analytics_db` and table `cardata`. The original used-car CSV was not provided with the SQL script. No original records are bundled or represented by the synthetic demo.

## Source details to confirm before redistributing the CSV

- Dataset title: Used-car inventory dataset (original title to confirm)
- Source URL: to be supplied from original download
- License / redistribution terms: to be verified from original source
- Download date / version: to be recorded from the source
- Row count: confirm on import

Do not publish raw data unless its license permits redistribution. Never publish private or employer data.

## Import

1. Run `sql/01_setup.sql`.
2. In Workbench, right-click `automotive_analytics_db` and open the Table Data Import Wizard.
3. Select your CSV, create or select the appropriate table named `cardata`, and check the field mappings. Confirm numeric `year` and text `fuel`; import additional original columns as appropriate.
4. If the table already exists, inspect it rather than importing duplicates.
5. Run the data quality checks, followed by the 13 business queries.

A separate synthetic demo in `sql/demo_sample.sql` allows the SQL to be demonstrated without the original file.
