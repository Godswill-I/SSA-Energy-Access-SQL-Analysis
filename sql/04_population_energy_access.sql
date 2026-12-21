-- =====================================================
-- PROJECT: Energy Access in Africa (2000-2024)
-- SCRIPT 04: Population-Based Energy Access Analysis
-- =====================================================

USE ssa_energy_access;


-- SECTION 1: Total Population Without Electricity
-- USE ssa_energy_access;

SELECT
    c.country_name,
    e.year,
    p.population_total,
    e.access_total,

    ROUND(
        p.population_total *
        (1 - e.access_total / 100),
        0
    ) AS people_without_electricity

FROM electricity_access e

INNER JOIN countries c
    ON e.country_code = c.country_code

INNER JOIN population p
    ON e.country_code = p.country_code
    AND e.year = p.year

WHERE e.year = 2024
  AND e.access_total IS NOT NULL

ORDER BY people_without_electricity DESC;

SELECT
    COUNT(*) AS countries_with_estimates,
    SUM(
        ROUND(
            p.population_total *
            (1 - e.access_total / 100),
            0
        )
    ) AS estimated_people_without_electricity

FROM electricity_access e

JOIN population p
    ON e.country_code = p.country_code
    AND e.year = p.year

WHERE e.year = 2024
  AND e.access_total IS NOT NULL;


-- SECTION 2: Rural Population Without Electricity
SELECT
    c.country_name,
    e.year,
    p.rural_population,
    e.access_rural,

    ROUND(
        p.rural_population *
        (1 - e.access_rural / 100),
        0
    ) AS rural_people_without_electricity

FROM electricity_access e

INNER JOIN countries c
    ON e.country_code = c.country_code

INNER JOIN population p
    ON e.country_code = p.country_code
    AND e.year = p.year

WHERE e.year = 2024
  AND e.access_rural IS NOT NULL

ORDER BY rural_people_without_electricity DESC;


SELECT
    COUNT(*) AS countries_with_rural_data,

    SUM(
        ROUND(
            p.rural_population *
            (1 - e.access_rural / 100),
            0
        )
    ) AS total_rural_people_without_electricity

FROM electricity_access e

JOIN population p
    ON e.country_code = p.country_code
    AND e.year = p.year

WHERE e.year = 2024
  AND e.access_rural IS NOT NULL;


-- SECTION 3: Population Without Clean Cooking
SELECT
    c.country_name,
    cc.year,
    p.population_total,
    cc.access_total,

    ROUND(
        p.population_total *
        (1 - cc.access_total / 100),
        0
    ) AS people_without_clean_cooking

FROM clean_cooking_access cc

JOIN countries c
    ON cc.country_code = c.country_code

JOIN population p
    ON cc.country_code = p.country_code
    AND cc.year = p.year

WHERE cc.year = 2023
  AND cc.access_total IS NOT NULL

ORDER BY people_without_clean_cooking DESC;


SELECT
    COUNT(*) AS countries_with_data,

    SUM(
        ROUND(
            p.population_total *
            (1 - cc.access_total / 100),
            0
        )
    ) AS total_people_without_clean_cooking

FROM clean_cooking_access cc

JOIN population p
    ON cc.country_code = p.country_code
    AND cc.year = p.year

WHERE cc.year = 2023
  AND cc.access_total IS NOT NULL;


-- SECTION 4: Historical Access Deficit Trends
SELECT
    e.year,

    COUNT(*) AS countries_with_data,

    ROUND(
        SUM(
            p.population_total *
            (1 - e.access_total / 100)
        ),
        0
    ) AS people_without_electricity

FROM electricity_access e

JOIN population p
    ON e.country_code = p.country_code
    AND e.year = p.year

WHERE e.access_total IS NOT NULL

GROUP BY e.year

ORDER BY e.year;

-- Historical Clean cooking access deficit (2000-2023)

USE ssa_energy_access;

SELECT
    cc.year,

    COUNT(DISTINCT cc.country_code) AS countries_with_data,

    ROUND(
        SUM(
            p.population_total *
            (100.0 - cc.access_total) / 100.0
        ),
        0
    ) AS people_without_clean_cooking

FROM clean_cooking_access AS cc

INNER JOIN population AS p
    ON cc.country_code = p.country_code
    AND cc.year = p.year

WHERE cc.year BETWEEN 2000 AND 2023
    AND cc.access_total IS NOT NULL
    AND p.population_total IS NOT NULL

GROUP BY cc.year

ORDER BY cc.year ASC;

-- BALANCED ELECTRICITY ACCESS DEFICIT
-- COMPARISON: 2000 VS 2024

WITH balanced_countries AS (
    SELECT country_code
    FROM electricity_access
    WHERE year IN (2000, 2024)
      AND access_total IS NOT NULL
    GROUP BY country_code
    HAVING COUNT(DISTINCT year) = 2
)

SELECT
    e.year,
    COUNT(DISTINCT e.country_code) AS countries,

    ROUND(
        SUM(
            p.population_total *
            (1 - e.access_total / 100)
        ),
        0
    ) AS people_without_electricity

FROM electricity_access e

JOIN balanced_countries b
    ON e.country_code = b.country_code

JOIN population p
    ON e.country_code = p.country_code
    AND e.year = p.year

WHERE e.year IN (2000, 2024)

GROUP BY e.year

ORDER BY e.year;


-- SECTION 5: Population-Weighted Access Rates
SELECT
    e.year,

    COUNT(DISTINCT e.country_code) AS countries,

    ROUND(
        SUM(p.population_total * e.access_total)
        / SUM(p.population_total),
        2
    ) AS weighted_electricity_access_pct

FROM electricity_access e

JOIN population p
    ON e.country_code = p.country_code
    AND e.year = p.year

WHERE e.year = 2024
  AND e.access_total IS NOT NULL

GROUP BY e.year;


SELECT
    e.year,

    COUNT(DISTINCT e.country_code) AS countries,

    ROUND(
        AVG(e.access_total),
        2
    ) AS unweighted_access_pct,

    ROUND(
        SUM(p.population_total * e.access_total)
        / SUM(p.population_total),
        2
    ) AS weighted_access_pct

FROM electricity_access e

JOIN population p
    ON e.country_code = p.country_code
    AND e.year = p.year

WHERE e.year = 2024
  AND e.access_total IS NOT NULL

GROUP BY e.year;

-- POPULATION-WEIGHTED RURAL ELECTRICITY (2024)

SELECT
    e.year,

    COUNT(DISTINCT e.country_code) AS countries,

    ROUND(
        AVG(e.access_rural),
        2
    ) AS unweighted_rural_access_pct,

    ROUND(
        SUM(p.rural_population * e.access_rural)
        / SUM(p.rural_population),
        2
    ) AS weighted_rural_access_pct

FROM electricity_access e

JOIN population p
    ON e.country_code = p.country_code
    AND e.year = p.year

WHERE e.year = 2024
  AND e.access_rural IS NOT NULL

GROUP BY e.year;


-- =====================================================
-- STEP 64.4: POPULATION-WEIGHTED CLEAN COOKING ACCESS
-- YEAR: 2023
-- =====================================================

SELECT
    cc.year,

    COUNT(DISTINCT cc.country_code) AS countries,

    ROUND(
        AVG(cc.access_total),
        2
    ) AS unweighted_clean_cooking_pct,

    ROUND(
        SUM(p.population_total * cc.access_total)
        / SUM(p.population_total),
        2
    ) AS weighted_clean_cooking_pct

FROM clean_cooking_access cc

JOIN population p
    ON cc.country_code = p.country_code
    AND cc.year = p.year

WHERE cc.year = 2023
  AND cc.access_total IS NOT NULL

GROUP BY cc.year;




-- =====================================================
-- SECTION 7: PORTFOLIO VISUALISATIONS
-- CHART 1: ELECTRICITY ACCESS DEFICIT TREND
-- =====================================================
WITH complete_countries AS (

    SELECT country_code

    FROM electricity_access

    WHERE year BETWEEN 2000 AND 2024
      AND access_total IS NOT NULL

    GROUP BY country_code

    HAVING COUNT(DISTINCT year) = 25
)

SELECT
    e.year,

    COUNT(DISTINCT e.country_code) AS countries,

    ROUND(
        SUM(
            p.population_total *
            (1 - e.access_total / 100)
        ) / 1000000,
        2
    ) AS people_without_electricity_millions

FROM electricity_access e

JOIN complete_countries c
    ON e.country_code = c.country_code

JOIN population p
    ON e.country_code = p.country_code
    AND e.year = p.year

WHERE e.year BETWEEN 2000 AND 2024

GROUP BY e.year

ORDER BY e.year;



-- =====================================================
-- CHART 2: CLEAN COOKING ACCESS DEFICIT TREND
-- PERIOD: 2000-2023
-- =====================================================

WITH complete_countries AS (

    SELECT country_code

    FROM clean_cooking_access

    WHERE year BETWEEN 2000 AND 2023
      AND access_total IS NOT NULL

    GROUP BY country_code

    HAVING COUNT(DISTINCT year) = 24
)

SELECT
    cc.year,

    COUNT(DISTINCT cc.country_code) AS countries,

    ROUND(
        SUM(
            p.population_total *
            (1 - cc.access_total / 100)
        ) / 1000000,
        2
    ) AS people_without_clean_cooking_millions

FROM clean_cooking_access cc

JOIN complete_countries c
    ON cc.country_code = c.country_code

JOIN population p
    ON cc.country_code = p.country_code
    AND cc.year = p.year

WHERE cc.year BETWEEN 2000 AND 2023

GROUP BY cc.year

ORDER BY cc.year;



-- =====================================================
-- CHART 3: TOP 10 ELECTRICITY ACCESS DEFICITS
-- YEAR: 2024
-- =====================================================

SELECT
    c.country_name,

    ROUND(
        p.population_total *
        (1 - e.access_total / 100) / 1000000,
        2
    ) AS people_without_electricity_millions

FROM electricity_access e

JOIN countries c
    ON e.country_code = c.country_code

JOIN population p
    ON e.country_code = p.country_code
    AND e.year = p.year

WHERE e.year = 2024
  AND e.access_total IS NOT NULL

ORDER BY people_without_electricity_millions DESC

LIMIT 10;



-- Identify countries with complete electricity
-- and clean cooking data from 2000 to 2023

WITH balanced AS (
    SELECT
        e.country_code

    FROM electricity_access e

    INNER JOIN clean_cooking_access cc
        ON e.country_code = cc.country_code
        AND e.year = cc.year

    INNER JOIN population p
        ON e.country_code = p.country_code
        AND e.year = p.year

    WHERE e.year BETWEEN 2000 AND 2023
      AND e.access_total IS NOT NULL
      AND cc.access_total IS NOT NULL
      AND p.population_total IS NOT NULL

    GROUP BY e.country_code

    HAVING COUNT(DISTINCT e.year) = 24
)

SELECT
    c.country_code,
    c.country_name

FROM countries c

LEFT JOIN balanced b
    ON c.country_code = b.country_code

WHERE b.country_code IS NULL

ORDER BY c.country_name;


-- =====================================================
-- BALANCED ELECTRICITY VS CLEAN COOKING DEFICITS
-- PERIOD: 2000-2023
-- =====================================================

WITH balanced AS (

    SELECT
        e.country_code

    FROM electricity_access e

    INNER JOIN clean_cooking_access cc
        ON e.country_code = cc.country_code
        AND e.year = cc.year

    INNER JOIN population p
        ON e.country_code = p.country_code
        AND e.year = p.year

    WHERE e.year BETWEEN 2000 AND 2023
      AND e.access_total IS NOT NULL
      AND cc.access_total IS NOT NULL
      AND p.population_total IS NOT NULL

    GROUP BY e.country_code

    HAVING COUNT(DISTINCT e.year) = 24
)

SELECT
    e.year,

    COUNT(DISTINCT e.country_code) AS countries,

    ROUND(
        SUM(
            p.population_total *
            (100.0 - e.access_total) / 100.0
        ) / 1000000,
        2
    ) AS electricity_deficit_millions,

    ROUND(
        SUM(
            p.population_total *
            (100.0 - cc.access_total) / 100.0
        ) / 1000000,
        2
    ) AS clean_cooking_deficit_millions

FROM electricity_access e

INNER JOIN balanced b
    ON e.country_code = b.country_code

INNER JOIN clean_cooking_access cc
    ON e.country_code = cc.country_code
    AND e.year = cc.year

INNER JOIN population p
    ON e.country_code = p.country_code
    AND e.year = p.year

WHERE e.year BETWEEN 2000 AND 2023

GROUP BY e.year

ORDER BY e.year;