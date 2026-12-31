-- Synthetic demo only. Run ONCE in a fresh automotive_sql_demo schema.
-- This does NOT contain records from the original used-car dataset.
CREATE DATABASE IF NOT EXISTS automotive_sql_demo;
USE automotive_sql_demo;

CREATE TABLE cardata (
    record_id INT PRIMARY KEY,
    year INT NOT NULL,
    fuel VARCHAR(30) NOT NULL
);

INSERT INTO cardata (record_id, year, fuel) VALUES
    (1, 2014, 'Petrol'),
    (2, 2015, 'Diesel'),
    (3, 2018, 'CNG'),
    (4, 2020, 'Petrol'),
    (5, 2020, 'Petrol'),
    (6, 2020, 'Diesel'),
    (7, 2020, 'CNG'),
    (8, 2021, 'Petrol'),
    (9, 2022, 'Diesel'),
    (10, 2023, 'Petrol'),
    (11, 2023, 'CNG'),
    (12, 2024, 'Electric');

-- With automotive_sql_demo still selected, run 03_business_analysis.sql.
-- Demo results will differ from the original dataset.
