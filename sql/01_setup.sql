-- Run one time before importing the original CSV.
-- No data is deleted or overwritten.
CREATE DATABASE IF NOT EXISTS automotive_analytics_db;
USE automotive_analytics_db;

-- Import your original CSV as a table named cardata using MySQL Workbench.
-- If already imported, inspect the existing table instead of re-importing.
SHOW TABLES;
