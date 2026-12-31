-- AUTOMOTIVE MARKET ANALYTICS
-- Author: Pavan Naybayi
-- Engine: MySQL 8.0
-- Select the database containing cardata before running.
-- All 13 statements are read-only.

-- Q01. Retrieve all car records.
SELECT *
FROM cardata;

-- Q02. Count all car records in the dataset.
SELECT COUNT(*) AS total_cars
FROM cardata;

-- Q03. Count records from the year 2023.
SELECT COUNT(*) AS total_cars
FROM cardata
WHERE year = 2023;

-- Q04. Count records for each of 2020, 2021 and 2022.
SELECT year, COUNT(*) AS total_cars
FROM cardata
WHERE year IN (2020, 2021, 2022)
GROUP BY year
ORDER BY year;

-- Q05. Count records by year.
SELECT year, COUNT(*) AS total_cars
FROM cardata
GROUP BY year
ORDER BY year;

-- Q06. Count diesel cars from 2020.
SELECT COUNT(*) AS total_diesel_cars
FROM cardata
WHERE fuel = 'Diesel'
  AND year = 2020;

-- Q07. Count petrol cars from 2020.
SELECT COUNT(*) AS total_petrol_cars
FROM cardata
WHERE fuel = 'Petrol'
  AND year = 2020;

-- Q08. Count petrol, diesel and CNG cars by year and fuel.
SELECT year, fuel, COUNT(*) AS total_cars
FROM cardata
WHERE fuel IN ('Petrol', 'Diesel', 'CNG')
GROUP BY year, fuel
ORDER BY year, fuel;

-- Q09. Identify years with more than 100 records.
SELECT year, COUNT(*) AS total_cars
FROM cardata
WHERE year IS NOT NULL
GROUP BY year
HAVING COUNT(*) > 100
ORDER BY total_cars DESC, year;

-- Q10. Identify years with 100 or fewer records.
SELECT year, COUNT(*) AS total_cars
FROM cardata
WHERE year IS NOT NULL
GROUP BY year
HAVING COUNT(*) <= 100
ORDER BY year;

-- Q11. Identify years with 50 or fewer records.
SELECT year, COUNT(*) AS total_cars
FROM cardata
WHERE year IS NOT NULL
GROUP BY year
HAVING COUNT(*) <= 50
ORDER BY year;

-- Q12. Count cars from 2015 through 2023, inclusive.
SELECT COUNT(*) AS total_cars
FROM cardata
WHERE year BETWEEN 2015 AND 2023;

-- Q13. Retrieve all records from 2015 through 2023, inclusive.
SELECT *
FROM cardata
WHERE year BETWEEN 2015 AND 2023
ORDER BY year;
