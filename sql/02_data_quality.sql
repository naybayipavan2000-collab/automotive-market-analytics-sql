-- Run with automotive_analytics_db selected, after importing cardata.
-- Check schema before running business analysis.
DESCRIBE cardata;

-- Missing key analytical fields.
SELECT
    COUNT(*) AS total_records,
    COUNT(CASE WHEN year IS NULL THEN 1 END) AS missing_year,
    COUNT(CASE WHEN fuel IS NULL OR TRIM(fuel) = '' THEN 1 END) AS missing_fuel
FROM cardata;

-- Year coverage. Investigate unexpected and missing year values.
SELECT MIN(year) AS earliest_year, MAX(year) AS latest_year
FROM cardata;

-- Inspect fuel labels before filtering, including missing values.
SELECT fuel, COUNT(*) AS record_count
FROM cardata
GROUP BY fuel
ORDER BY record_count DESC, fuel;

-- Reconcile selected fuel totals to overall 2020 records.
SELECT
    COUNT(*) AS total_records,
    COUNT(CASE WHEN fuel = 'Petrol' THEN 1 END) AS petrol_records,
    COUNT(CASE WHEN fuel = 'Diesel' THEN 1 END) AS diesel_records,
    COUNT(CASE WHEN fuel = 'CNG' THEN 1 END) AS cng_records
FROM cardata
WHERE year = 2020;
