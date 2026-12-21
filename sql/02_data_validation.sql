-- =====================================================
-- PROJECT: Energy Access in Sub-Saharan Africa
-- PURPOSE: Data validation and quality checks
-- =====================================================

USE ssa_energy_access;


-- -----------------------------------------------------
-- 1. COUNT RECORDS IN ALL TABLES
-- -----------------------------------------------------

SELECT
    'Countries' AS table_name,
    COUNT(*) AS total_records
FROM countries

UNION ALL

SELECT
    'Electricity Access',
    COUNT(*)
FROM electricity_access

UNION ALL

SELECT
    'Clean Cooking Access',
    COUNT(*)
FROM clean_cooking_access;


-- -----------------------------------------------------
-- 2. COUNT DISTINCT COUNTRIES
-- -----------------------------------------------------

SELECT
    COUNT(DISTINCT country_code) AS total_countries
FROM electricity_access;


SELECT
    COUNT(DISTINCT country_code) AS total_countries
FROM clean_cooking_access;


-- -----------------------------------------------------
-- 3. CHECK YEAR COVERAGE
-- -----------------------------------------------------

SELECT
    MIN(year) AS earliest_year,
    MAX(year) AS latest_year
FROM electricity_access;


SELECT
    MIN(year) AS earliest_year,
    MAX(year) AS latest_year
FROM clean_cooking_access;


-- -----------------------------------------------------
-- 4. CHECK MISSING ELECTRICITY VALUES
-- -----------------------------------------------------

SELECT
    COUNT(*) AS total_records,

    SUM(access_total IS NULL) AS missing_total,

    SUM(access_rural IS NULL) AS missing_rural,

    SUM(access_urban IS NULL) AS missing_urban

FROM electricity_access;


-- -----------------------------------------------------
-- 5. CHECK MISSING CLEAN COOKING VALUES
-- -----------------------------------------------------

SELECT
    COUNT(*) AS total_records,

    SUM(access_total IS NULL) AS missing_clean_cooking

FROM clean_cooking_access;


-- -----------------------------------------------------
-- 6. CHECK DUPLICATE COUNTRY-YEAR RECORDS
-- -----------------------------------------------------

SELECT
    country_code,
    year,
    COUNT(*) AS duplicate_count

FROM electricity_access

GROUP BY country_code, year

HAVING COUNT(*) > 1;


SELECT
    country_code,
    year,
    COUNT(*) AS duplicate_count

FROM clean_cooking_access

GROUP BY country_code, year

HAVING COUNT(*) > 1;


-- -----------------------------------------------------
-- 7. CHECK COUNTRIES WITHOUT ELECTRICITY DATA
-- -----------------------------------------------------

SELECT
    c.country_code,
    c.country_name

FROM countries c

LEFT JOIN electricity_access e
    ON c.country_code = e.country_code

WHERE e.country_code IS NULL;


-- -----------------------------------------------------
-- 8. CHECK COUNTRIES WITHOUT CLEAN COOKING DATA
-- -----------------------------------------------------

SELECT
    c.country_code,
    c.country_name

FROM countries c

LEFT JOIN clean_cooking_access cc
    ON c.country_code = cc.country_code

WHERE cc.country_code IS NULL;


-- -----------------------------------------------------
-- 9. VERIFY ANGOLA'S 2007 OBSERVATION
-- -----------------------------------------------------

SELECT
    country_code,
    year,
    access_total,
    access_rural,
    access_urban

FROM electricity_access

WHERE country_code = 'AGO'
  AND year = 2007;


-- -----------------------------------------------------
-- 10. VERIFY SOUTH SUDAN'S CLEAN COOKING DATA
-- -----------------------------------------------------

SELECT
    COUNT(*) AS total_records,
    MIN(year) AS earliest_year,
    MAX(year) AS latest_year

FROM clean_cooking_access

WHERE country_code = 'SSD';


-- -----------------------------------------------------
-- 11: IDENTIFY MISSING COUNTRY-YEAR RECORDS
-- -----------------------------------------------------
-- Identify missing country-year combinations (2000-2024)

WITH RECURSIVE years AS (

    SELECT 2000 AS year

    UNION ALL

    SELECT year + 1
    FROM years
    WHERE year < 2024

),

expected_records AS (

    SELECT
        c.country_code,
        c.country_name,
        y.year

    FROM countries c

    CROSS JOIN years y

)

SELECT
    er.country_code,
    er.country_name,
    er.year

FROM expected_records er

LEFT JOIN electricity_access e
    ON er.country_code = e.country_code
    AND er.year = e.year

WHERE e.country_code IS NULL

ORDER BY er.country_name, er.year;