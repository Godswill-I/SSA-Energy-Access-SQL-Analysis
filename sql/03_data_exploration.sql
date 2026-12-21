-- =====================================================
-- PROJECT: Energy Access in Sub-Saharan Africa
-- PURPOSE: Exploratory Data Analysis
-- =====================================================

USE ssa_energy_access;


-- -----------------------------------------------------
-- 1. PREVIEW ELECTRICITY ACCESS DATA
-- -----------------------------------------------------

SELECT *
FROM electricity_access
LIMIT 10;


-- -----------------------------------------------------
-- 2. PREVIEW CLEAN COOKING DATA
-- -----------------------------------------------------

SELECT *
FROM clean_cooking_access
LIMIT 10;


-- -----------------------------------------------------
-- 3. EXPLORE ANGOLA'S ELECTRICITY ACCESS
-- -----------------------------------------------------

SELECT
    country_code,
    year,
    access_total,
    access_rural,
    access_urban

FROM electricity_access

WHERE country_code = 'AGO'

ORDER BY year;


-- -----------------------------------------------------
-- 4. EXPLORE SOUTH SUDAN'S CLEAN COOKING ACCESS
-- -----------------------------------------------------

SELECT
    country_code,
    year,
    access_total

FROM clean_cooking_access

WHERE country_code = 'SSD'

ORDER BY year;


-- -----------------------------------------------------
-- 5. AVERAGE ELECTRICITY ACCESS BY YEAR (2000-2024)
-- -----------------------------------------------------

SELECT
    year,
    ROUND(AVG(access_total), 2) AS avg_electricity_access
FROM electricity_access
GROUP BY year
ORDER BY year;

-- -----------------------------------------------------
-- 6. AVERAGE ELECTRICITY ACCESS AND DATA COVERAGE
-- -----------------------------------------------------

SELECT
    year,
    COUNT(access_total) AS countries_with_data,
    ROUND(AVG(access_total), 2) AS avg_electricity_access
FROM electricity_access
GROUP BY year
ORDER BY year;

-- -----------------------------------------------------
-- 7. ELECTRICITY ACCESS CHANGE: 2000 VS 2024
--    SAME COUNTRIES IN BOTH YEARS
-- -----------------------------------------------------

SELECT
    COUNT(*) AS countries_compared,

    ROUND(AVG(e2000.access_total), 2) AS avg_access_2000,

    ROUND(AVG(e2024.access_total), 2) AS avg_access_2024,

    ROUND(
        AVG(e2024.access_total - e2000.access_total),
        2
    ) AS change_percentage_points

FROM electricity_access e2000

INNER JOIN electricity_access e2024
    ON e2000.country_code = e2024.country_code

WHERE e2000.year = 2000
  AND e2024.year = 2024
  AND e2000.access_total IS NOT NULL
  AND e2024.access_total IS NOT NULL;

-- -----------------------------------------------------
-- 8. COUNTRY-LEVEL ELECTRICITY ACCESS IMPROVEMENT
--    2000 VS 2024
-- -----------------------------------------------------

SELECT
    c.country_name,
    e2000.access_total AS access_2000,
    e2024.access_total AS access_2024,

    ROUND(
        e2024.access_total - e2000.access_total,
        2
    ) AS improvement_pp

FROM countries c

INNER JOIN electricity_access e2000
    ON c.country_code = e2000.country_code

INNER JOIN electricity_access e2024
    ON c.country_code = e2024.country_code

WHERE e2000.year = 2000
  AND e2024.year = 2024
  AND e2000.access_total IS NOT NULL
  AND e2024.access_total IS NOT NULL

ORDER BY improvement_pp DESC;


-- -----------------------------------------------------
-- 9. COUNTRIES WITH LOWEST ELECTRICITY ACCESS IN 2024
-- -----------------------------------------------------

SELECT
    c.country_name,
    e.year,
    e.access_total AS electricity_access_2024

FROM countries c

INNER JOIN electricity_access e
    ON c.country_code = e.country_code

WHERE e.year = 2024
  AND e.access_total IS NOT NULL

ORDER BY e.access_total ASC

LIMIT 10;


-- -----------------------------------------------------
-- 10. RURAL-URBAN ELECTRICITY ACCESS GAP (2024)
-- -----------------------------------------------------

SELECT
    c.country_name,

    e.access_urban,

    e.access_rural,

    ROUND(
        e.access_urban - e.access_rural,
        2
    ) AS urban_rural_gap_pp

FROM countries c

INNER JOIN electricity_access e
    ON c.country_code = e.country_code

WHERE e.year = 2024
  AND e.access_urban IS NOT NULL
  AND e.access_rural IS NOT NULL

ORDER BY urban_rural_gap_pp DESC;


-- -----------------------------------------------------
-- 11. AVERAGE RURAL-URBAN ELECTRICITY ACCESS GAP (2024)
-- -----------------------------------------------------

SELECT
    year,
    COUNT(*) AS countries_compared,

    ROUND(AVG(access_urban), 2) AS avg_urban_access,

    ROUND(AVG(access_rural), 2) AS avg_rural_access,

    ROUND(
        AVG(access_urban - access_rural),
        2
    ) AS avg_urban_rural_gap_pp

FROM electricity_access

WHERE year = 2024
  AND access_urban IS NOT NULL
  AND access_rural IS NOT NULL

GROUP BY year;


-- -----------------------------------------------------
-- 12. RURAL-URBAN ELECTRICITY ACCESS GAP OVER TIME
-- -----------------------------------------------------

SELECT
    year,

    COUNT(*) AS countries_compared,

    ROUND(AVG(access_urban), 2) AS avg_urban_access,

    ROUND(AVG(access_rural), 2) AS avg_rural_access,

    ROUND(
        AVG(access_urban - access_rural),
        2
    ) AS avg_urban_rural_gap_pp

FROM electricity_access

WHERE access_urban IS NOT NULL
  AND access_rural IS NOT NULL

GROUP BY year

ORDER BY year;


-- -----------------------------------------------------
-- 13. RURAL-URBAN GAP CHANGE: 2000 VS 2024
--     BALANCED COUNTRY COMPARISON
-- -----------------------------------------------------

SELECT
    COUNT(*) AS countries_compared,

    ROUND(
        AVG(e2000.access_urban - e2000.access_rural),
        2
    ) AS avg_gap_2000,

    ROUND(
        AVG(e2024.access_urban - e2024.access_rural),
        2
    ) AS avg_gap_2024,

    ROUND(
        AVG(
            (e2024.access_urban - e2024.access_rural)
            -
            (e2000.access_urban - e2000.access_rural)
        ),
        2
    ) AS change_in_gap_pp

FROM electricity_access e2000

INNER JOIN electricity_access e2024
    ON e2000.country_code = e2024.country_code

WHERE e2000.year = 2000
  AND e2024.year = 2024

  AND e2000.access_urban IS NOT NULL
  AND e2000.access_rural IS NOT NULL

  AND e2024.access_urban IS NOT NULL
  AND e2024.access_rural IS NOT NULL;
  
  
  -- -----------------------------------------------------
-- 14. COUNTRY-LEVEL CHANGE IN RURAL-URBAN GAP
--     2000 VS 2024
-- -----------------------------------------------------

SELECT
    c.country_name,

    ROUND(
        e2000.access_urban - e2000.access_rural,
        2
    ) AS gap_2000,

    ROUND(
        e2024.access_urban - e2024.access_rural,
        2
    ) AS gap_2024,

    ROUND(
        (e2024.access_urban - e2024.access_rural)
        -
        (e2000.access_urban - e2000.access_rural),
        2
    ) AS gap_change_pp

FROM countries c

INNER JOIN electricity_access e2000
    ON c.country_code = e2000.country_code

INNER JOIN electricity_access e2024
    ON c.country_code = e2024.country_code

WHERE e2000.year = 2000
  AND e2024.year = 2024

  AND e2000.access_urban IS NOT NULL
  AND e2000.access_rural IS NOT NULL

  AND e2024.access_urban IS NOT NULL
  AND e2024.access_rural IS NOT NULL

ORDER BY gap_change_pp ASC;



-- -----------------------------------------------------
-- 15. RURAL AND URBAN ELECTRICITY ACCESS CHANGES
--     FOR COUNTRIES WITH WIDENING GAPS
-- -----------------------------------------------------

SELECT
    c.country_name,

    e2000.access_rural AS rural_2000,
    e2024.access_rural AS rural_2024,

    ROUND(
        e2024.access_rural - e2000.access_rural,
        2
    ) AS rural_change_pp,

    e2000.access_urban AS urban_2000,
    e2024.access_urban AS urban_2024,

    ROUND(
        e2024.access_urban - e2000.access_urban,
        2
    ) AS urban_change_pp

FROM countries c

INNER JOIN electricity_access e2000
    ON c.country_code = e2000.country_code

INNER JOIN electricity_access e2024
    ON c.country_code = e2024.country_code

WHERE e2000.year = 2000
  AND e2024.year = 2024

  AND c.country_code IN ('TCD', 'BFA', 'AGO')

ORDER BY c.country_name;



-- -----------------------------------------------------
-- 16. AVERAGE CLEAN COOKING ACCESS BY YEAR (2000-2023)
-- -----------------------------------------------------

SELECT
    year,

    COUNT(access_total) AS countries_with_data,

    ROUND(
        AVG(access_total),
        2
    ) AS avg_clean_cooking_access

FROM clean_cooking_access

GROUP BY year

ORDER BY year;


-- -----------------------------------------------------
-- 17. TOP 10 COUNTRIES BY CLEAN COOKING ACCESS (2023)
-- -----------------------------------------------------

SELECT
    c.country_name,
    cc.year,
    cc.access_total AS clean_cooking_access_2023

FROM countries c

INNER JOIN clean_cooking_access cc
    ON c.country_code = cc.country_code

WHERE cc.year = 2023
  AND cc.access_total IS NOT NULL

ORDER BY cc.access_total DESC

LIMIT 10;


-- -----------------------------------------------------
-- 18. BOTTOM 10 COUNTRIES BY CLEAN COOKING ACCESS (2023)
-- -----------------------------------------------------

SELECT
    c.country_name,
    cc.year,
    cc.access_total AS clean_cooking_access_2023

FROM countries c

INNER JOIN clean_cooking_access cc
    ON c.country_code = cc.country_code

WHERE cc.year = 2023
  AND cc.access_total IS NOT NULL

ORDER BY cc.access_total ASC

LIMIT 10;


-- -----------------------------------------------------
-- 19. CLEAN COOKING ACCESS IMPROVEMENT (2000-2023)
-- -----------------------------------------------------

SELECT
    c.country_name,

    cc2000.access_total AS access_2000,

    cc2023.access_total AS access_2023,

    ROUND(
        cc2023.access_total - cc2000.access_total,
        2
    ) AS improvement_pp

FROM countries c

INNER JOIN clean_cooking_access cc2000
    ON c.country_code = cc2000.country_code

INNER JOIN clean_cooking_access cc2023
    ON c.country_code = cc2023.country_code

WHERE cc2000.year = 2000
  AND cc2023.year = 2023

  AND cc2000.access_total IS NOT NULL
  AND cc2023.access_total IS NOT NULL

ORDER BY improvement_pp DESC;


-- -----------------------------------------------------
-- 20. ELECTRICITY VS CLEAN COOKING ACCESS (2023)
-- -----------------------------------------------------

SELECT
    c.country_name,

    e.access_total AS electricity_access,

    cc.access_total AS clean_cooking_access,

    ROUND(
        e.access_total - cc.access_total,
        2
    ) AS access_gap_pp

FROM countries c

INNER JOIN electricity_access e
    ON c.country_code = e.country_code

INNER JOIN clean_cooking_access cc
    ON c.country_code = cc.country_code
    AND e.year = cc.year

WHERE e.year = 2023
  AND e.access_total IS NOT NULL
  AND cc.access_total IS NOT NULL

ORDER BY access_gap_pp DESC;


-- -----------------------------------------------------
-- 21. ELECTRICITY VS CLEAN COOKING USING A CTE
-- -----------------------------------------------------

WITH energy_access_comparison AS (

    SELECT
        c.country_name,

        e.access_total AS electricity_access,

        cc.access_total AS clean_cooking_access,

        ROUND(
            e.access_total - cc.access_total,
            2
        ) AS access_gap_pp

    FROM countries c

    INNER JOIN electricity_access e
        ON c.country_code = e.country_code

    INNER JOIN clean_cooking_access cc
        ON c.country_code = cc.country_code
        AND e.year = cc.year

    WHERE e.year = 2023
      AND e.access_total IS NOT NULL
      AND cc.access_total IS NOT NULL

)

SELECT *
FROM energy_access_comparison
ORDER BY access_gap_pp DESC;

-- -----------------------------------------------------
-- 22. COUNTRIES WITH ACCESS GAPS OF AT LEAST 50 PP
-- -----------------------------------------------------

WITH energy_access_comparison AS (

    SELECT
        c.country_name,

        e.access_total AS electricity_access,

        cc.access_total AS clean_cooking_access,

        ROUND(
            e.access_total - cc.access_total,
            2
        ) AS access_gap_pp

    FROM countries c

    INNER JOIN electricity_access e
        ON c.country_code = e.country_code

    INNER JOIN clean_cooking_access cc
        ON c.country_code = cc.country_code
        AND e.year = cc.year

    WHERE e.year = 2023
      AND e.access_total IS NOT NULL
      AND cc.access_total IS NOT NULL

)

SELECT *
FROM energy_access_comparison

WHERE access_gap_pp >= 50

ORDER BY access_gap_pp DESC;


-- -----------------------------------------------------
-- 23. CLASSIFY ENERGY ACCESS GAPS USING CASE WHEN
-- -----------------------------------------------------

WITH energy_access_comparison AS (

    SELECT
        c.country_name,

        e.access_total AS electricity_access,

        cc.access_total AS clean_cooking_access,

        ROUND(
            e.access_total - cc.access_total,
            2
        ) AS access_gap_pp

    FROM countries c

    INNER JOIN electricity_access e
        ON c.country_code = e.country_code

    INNER JOIN clean_cooking_access cc
        ON c.country_code = cc.country_code
        AND e.year = cc.year

    WHERE e.year = 2023
      AND e.access_total IS NOT NULL
      AND cc.access_total IS NOT NULL

)

SELECT
    country_name,
    electricity_access,
    clean_cooking_access,
    access_gap_pp,

    CASE
        WHEN access_gap_pp >= 50 THEN 'Very large gap'
        WHEN access_gap_pp >= 30 THEN 'Large gap'
        WHEN access_gap_pp >= 10 THEN 'Moderate gap'
        WHEN access_gap_pp >= 0 THEN 'Small gap'
        ELSE 'Clean cooking access higher'
    END AS gap_category

FROM energy_access_comparison

ORDER BY access_gap_pp DESC;


-- -----------------------------------------------------
-- 24. COUNT COUNTRIES BY ENERGY ACCESS GAP CATEGORY
-- -----------------------------------------------------

WITH energy_access_comparison AS (

    SELECT
        c.country_name,

        ROUND(
            e.access_total - cc.access_total,
            2
        ) AS access_gap_pp

    FROM countries c

    INNER JOIN electricity_access e
        ON c.country_code = e.country_code

    INNER JOIN clean_cooking_access cc
        ON c.country_code = cc.country_code
        AND e.year = cc.year

    WHERE e.year = 2023
      AND e.access_total IS NOT NULL
      AND cc.access_total IS NOT NULL
),

gap_categories AS (

    SELECT
        country_name,
        access_gap_pp,

        CASE
            WHEN access_gap_pp >= 50 THEN 'Very large gap'
            WHEN access_gap_pp >= 30 THEN 'Large gap'
            WHEN access_gap_pp >= 10 THEN 'Moderate gap'
            WHEN access_gap_pp >= 0 THEN 'Small gap'
            ELSE 'Clean cooking access higher'
        END AS gap_category

    FROM energy_access_comparison
)

SELECT
    gap_category,
    COUNT(*) AS number_of_countries

FROM gap_categories

GROUP BY gap_category

ORDER BY number_of_countries DESC;


-- -----------------------------------------------------
-- 25. RANK COUNTRIES BY ELECTRICITY ACCESS (2024)
-- -----------------------------------------------------

SELECT
    c.country_name,
    e.access_total AS electricity_access_2024,

    RANK() OVER (
        ORDER BY e.access_total DESC
    ) AS electricity_rank

FROM countries c

INNER JOIN electricity_access e
    ON c.country_code = e.country_code

WHERE e.year = 2024
  AND e.access_total IS NOT NULL

ORDER BY electricity_rank, c.country_name;


-- -----------------------------------------------------
-- 26. YEAR-ON-YEAR ELECTRICITY ACCESS CHANGES
-- -----------------------------------------------------

WITH yearly_access AS (

    SELECT
        c.country_name,
        e.country_code,
        e.year,
        e.access_total,

        LAG(e.access_total) OVER (
            PARTITION BY e.country_code
            ORDER BY e.year
        ) AS previous_year_access,

        LAG(e.year) OVER (
            PARTITION BY e.country_code
            ORDER BY e.year
        ) AS previous_year

    FROM electricity_access e

    INNER JOIN countries c
        ON e.country_code = c.country_code

)

SELECT
    country_name,
    year,
    access_total,
    previous_year_access,

    ROUND(
        access_total - previous_year_access,
        2
    ) AS change_pp

FROM yearly_access

WHERE year = previous_year + 1

ORDER BY country_name, year;


-- -----------------------------------------------------
-- 26. YEAR-ON-YEAR ELECTRICITY ACCESS CHANGES
-- -----------------------------------------------------

WITH yearly_access AS (

    SELECT
        c.country_name,
        e.country_code,
        e.year,
        e.access_total,

        LAG(e.access_total) OVER (
            PARTITION BY e.country_code
            ORDER BY e.year
        ) AS previous_year_access,

        LAG(e.year) OVER (
            PARTITION BY e.country_code
            ORDER BY e.year
        ) AS previous_year

    FROM electricity_access e

    INNER JOIN countries c
        ON e.country_code = c.country_code

)

SELECT
    country_name,
    year,
    access_total,
    previous_year_access,

    ROUND(
        access_total - previous_year_access,
        2
    ) AS change_pp

FROM yearly_access

WHERE year = previous_year + 1

ORDER BY country_name, year;


-- -----------------------------------------------------
-- 27. LARGEST ANNUAL ELECTRICITY ACCESS CHANGES
-- -----------------------------------------------------

WITH yearly_access AS (

    SELECT
        c.country_name,
        e.country_code,
        e.year,
        e.access_total,

        LAG(e.access_total) OVER (
            PARTITION BY e.country_code
            ORDER BY e.year
        ) AS previous_year_access,

        LAG(e.year) OVER (
            PARTITION BY e.country_code
            ORDER BY e.year
        ) AS previous_year

    FROM electricity_access e

    INNER JOIN countries c
        ON e.country_code = c.country_code
)

SELECT
    country_name,
    year,
    previous_year_access,
    access_total,

    ROUND(
        access_total - previous_year_access,
        2
    ) AS annual_change_pp

FROM yearly_access

WHERE year = previous_year + 1
  AND access_total IS NOT NULL
  AND previous_year_access IS NOT NULL

ORDER BY annual_change_pp DESC

LIMIT 10;


-- -----------------------------------------------------
-- 28. LARGEST ANNUAL ELECTRICITY ACCESS DECLINES
-- -----------------------------------------------------

WITH yearly_access AS (

    SELECT
        c.country_name,
        e.country_code,
        e.year,
        e.access_total,

        LAG(e.access_total) OVER (
            PARTITION BY e.country_code
            ORDER BY e.year
        ) AS previous_year_access,

        LAG(e.year) OVER (
            PARTITION BY e.country_code
            ORDER BY e.year
        ) AS previous_year

    FROM electricity_access e

    INNER JOIN countries c
        ON e.country_code = c.country_code
)

SELECT
    country_name,
    year,
    previous_year_access,
    access_total,

    ROUND(
        access_total - previous_year_access,
        2
    ) AS annual_change_pp

FROM yearly_access

WHERE year = previous_year + 1
  AND access_total IS NOT NULL
  AND previous_year_access IS NOT NULL

ORDER BY annual_change_pp ASC

LIMIT 10;


-- -----------------------------------------------------
-- 29. FLAG LARGE ANNUAL ELECTRICITY ACCESS CHANGES
-- -----------------------------------------------------

WITH yearly_access AS (

    SELECT
        c.country_name,
        e.country_code,
        e.year,
        e.access_total,

        LAG(e.access_total) OVER (
            PARTITION BY e.country_code
            ORDER BY e.year
        ) AS previous_year_access,

        LAG(e.year) OVER (
            PARTITION BY e.country_code
            ORDER BY e.year
        ) AS previous_year

    FROM electricity_access e

    INNER JOIN countries c
        ON e.country_code = c.country_code
),

annual_changes AS (

    SELECT
        country_name,
        year,
        previous_year_access,
        access_total,

        ROUND(
            access_total - previous_year_access,
            2
        ) AS annual_change_pp

    FROM yearly_access

    WHERE year = previous_year + 1
      AND access_total IS NOT NULL
      AND previous_year_access IS NOT NULL
)

SELECT *
FROM annual_changes

WHERE ABS(annual_change_pp) >= 10

ORDER BY ABS(annual_change_pp) DESC;


-- -----------------------------------------------------
-- 30. YEAR-ON-YEAR CLEAN COOKING ACCESS CHANGES
-- -----------------------------------------------------

WITH yearly_cooking AS (

    SELECT
        c.country_name,
        cc.country_code,
        cc.year,
        cc.access_total,

        LAG(cc.access_total) OVER (
            PARTITION BY cc.country_code
            ORDER BY cc.year
        ) AS previous_year_access,

        LAG(cc.year) OVER (
            PARTITION BY cc.country_code
            ORDER BY cc.year
        ) AS previous_year

    FROM clean_cooking_access cc

    INNER JOIN countries c
        ON cc.country_code = c.country_code
)

SELECT
    country_name,
    year,
    previous_year_access,
    access_total,

    ROUND(
        access_total - previous_year_access,
        2
    ) AS annual_change_pp

FROM yearly_cooking

WHERE year = previous_year + 1
  AND access_total IS NOT NULL
  AND previous_year_access IS NOT NULL

ORDER BY annual_change_pp DESC

LIMIT 10;



-- -----------------------------------------------------
-- 31. LARGEST ANNUAL CLEAN COOKING ACCESS DECLINES
-- -----------------------------------------------------

WITH yearly_cooking AS (

    SELECT
        c.country_name,
        cc.country_code,
        cc.year,
        cc.access_total,

        LAG(cc.access_total) OVER (
            PARTITION BY cc.country_code
            ORDER BY cc.year
        ) AS previous_year_access,

        LAG(cc.year) OVER (
            PARTITION BY cc.country_code
            ORDER BY cc.year
        ) AS previous_year

    FROM clean_cooking_access cc

    INNER JOIN countries c
        ON cc.country_code = c.country_code
)

SELECT
    country_name,
    year,
    previous_year_access,
    access_total,

    ROUND(
        access_total - previous_year_access,
        2
    ) AS annual_change_pp

FROM yearly_cooking

WHERE year = previous_year + 1
  AND access_total IS NOT NULL
  AND previous_year_access IS NOT NULL

ORDER BY annual_change_pp ASC

LIMIT 10;


-- -----------------------------------------------------
-- 32. COUNTRIES WITH STAGNANT CLEAN COOKING ACCESS
--     2000 VS 2023
-- -----------------------------------------------------

WITH cooking_change AS (

    SELECT
        c.country_name,

        cc2000.access_total AS access_2000,

        cc2023.access_total AS access_2023,

        ROUND(
            cc2023.access_total - cc2000.access_total,
            2
        ) AS change_pp

    FROM countries c

    INNER JOIN clean_cooking_access cc2000
        ON c.country_code = cc2000.country_code

    INNER JOIN clean_cooking_access cc2023
        ON c.country_code = cc2023.country_code

    WHERE cc2000.year = 2000
      AND cc2023.year = 2023
      AND cc2000.access_total IS NOT NULL
      AND cc2023.access_total IS NOT NULL
)

SELECT *
FROM cooking_change

WHERE ABS(change_pp) < 1

ORDER BY change_pp ASC;


-- -----------------------------------------------------
-- 33. COUNTRIES WITH PERSISTENTLY LOW CLEAN COOKING ACCESS
-- -----------------------------------------------------

WITH cooking_change AS (

    SELECT
        c.country_name,

        cc2000.access_total AS access_2000,

        cc2023.access_total AS access_2023,

        ROUND(
            cc2023.access_total - cc2000.access_total,
            2
        ) AS change_pp

    FROM countries c

    INNER JOIN clean_cooking_access cc2000
        ON c.country_code = cc2000.country_code

    INNER JOIN clean_cooking_access cc2023
        ON c.country_code = cc2023.country_code

    WHERE cc2000.year = 2000
      AND cc2023.year = 2023
      AND cc2000.access_total IS NOT NULL
      AND cc2023.access_total IS NOT NULL
)

SELECT
    country_name,
    access_2000,
    access_2023,
    change_pp

FROM cooking_change

WHERE access_2023 < 5
  AND ABS(change_pp) < 1

ORDER BY access_2023;


-- -----------------------------------------------------
-- 34. COMPARE ELECTRICITY AND CLEAN COOKING PROGRESS
--     2000 VS 2023
-- -----------------------------------------------------

WITH country_progress AS (

    SELECT
        c.country_code,
        c.country_name,

        e2000.access_total AS electricity_2000,
        e2023.access_total AS electricity_2023,

        cc2000.access_total AS cooking_2000,
        cc2023.access_total AS cooking_2023

    FROM countries c

    INNER JOIN electricity_access e2000
        ON c.country_code = e2000.country_code
        AND e2000.year = 2000

    INNER JOIN electricity_access e2023
        ON c.country_code = e2023.country_code
        AND e2023.year = 2023

    INNER JOIN clean_cooking_access cc2000
        ON c.country_code = cc2000.country_code
        AND cc2000.year = 2000

    INNER JOIN clean_cooking_access cc2023
        ON c.country_code = cc2023.country_code
        AND cc2023.year = 2023

    WHERE e2000.access_total IS NOT NULL
      AND e2023.access_total IS NOT NULL
      AND cc2000.access_total IS NOT NULL
      AND cc2023.access_total IS NOT NULL
)

SELECT
    COUNT(*) AS countries_compared,

    ROUND(
        AVG(electricity_2023 - electricity_2000),
        2
    ) AS avg_electricity_improvement_pp,

    ROUND(
        AVG(cooking_2023 - cooking_2000),
        2
    ) AS avg_cooking_improvement_pp

FROM country_progress;


-- -----------------------------------------------------
-- 35. COMPARE COUNTRY-LEVEL ELECTRICITY AND
--     CLEAN COOKING IMPROVEMENTS (2000-2023)
-- -----------------------------------------------------

WITH country_progress AS (

    SELECT
        c.country_name,

        e2023.access_total - e2000.access_total
            AS electricity_change_pp,

        cc2023.access_total - cc2000.access_total
            AS cooking_change_pp

    FROM countries c

    INNER JOIN electricity_access e2000
        ON c.country_code = e2000.country_code
        AND e2000.year = 2000

    INNER JOIN electricity_access e2023
        ON c.country_code = e2023.country_code
        AND e2023.year = 2023

    INNER JOIN clean_cooking_access cc2000
        ON c.country_code = cc2000.country_code
        AND cc2000.year = 2000

    INNER JOIN clean_cooking_access cc2023
        ON c.country_code = cc2023.country_code
        AND cc2023.year = 2023

    WHERE e2000.access_total IS NOT NULL
      AND e2023.access_total IS NOT NULL
      AND cc2000.access_total IS NOT NULL
      AND cc2023.access_total IS NOT NULL
)

SELECT
    country_name,

    ROUND(electricity_change_pp, 2)
        AS electricity_improvement,

    ROUND(cooking_change_pp, 2)
        AS cooking_improvement,

    ROUND(
        electricity_change_pp - cooking_change_pp,
        2
    ) AS progress_difference_pp

FROM country_progress

ORDER BY progress_difference_pp DESC;


-- -----------------------------------------------------
-- 36. COUNT COUNTRIES BY FASTER-IMPROVING INDICATOR
-- -----------------------------------------------------

WITH country_progress AS (

    SELECT
        c.country_code,

        e2023.access_total - e2000.access_total
            AS electricity_change_pp,

        cc2023.access_total - cc2000.access_total
            AS cooking_change_pp

    FROM countries c

    INNER JOIN electricity_access e2000
        ON c.country_code = e2000.country_code
        AND e2000.year = 2000

    INNER JOIN electricity_access e2023
        ON c.country_code = e2023.country_code
        AND e2023.year = 2023

    INNER JOIN clean_cooking_access cc2000
        ON c.country_code = cc2000.country_code
        AND cc2000.year = 2000

    INNER JOIN clean_cooking_access cc2023
        ON c.country_code = cc2023.country_code
        AND cc2023.year = 2023

    WHERE e2000.access_total IS NOT NULL
      AND e2023.access_total IS NOT NULL
      AND cc2000.access_total IS NOT NULL
      AND cc2023.access_total IS NOT NULL
),

progress_categories AS (

    SELECT
        country_code,

        CASE
            WHEN electricity_change_pp > cooking_change_pp
                THEN 'Electricity improved faster'

            WHEN electricity_change_pp < cooking_change_pp
                THEN 'Clean cooking improved faster'

            ELSE 'Equal improvement'
        END AS progress_category

    FROM country_progress
)

SELECT
    progress_category,
    COUNT(*) AS number_of_countries

FROM progress_categories

GROUP BY progress_category

ORDER BY number_of_countries DESC;


-- VERIFY ELECTRICITY VS CLEAN COOKING PROGRESS

WITH country_progress AS (

    SELECT
        c.country_code,

        e2023.access_total - e2000.access_total
            AS electricity_change_pp,

        cc2023.access_total - cc2000.access_total
            AS cooking_change_pp

    FROM countries c

    INNER JOIN electricity_access e2000
        ON c.country_code = e2000.country_code
        AND e2000.year = 2000

    INNER JOIN electricity_access e2023
        ON c.country_code = e2023.country_code
        AND e2023.year = 2023

    INNER JOIN clean_cooking_access cc2000
        ON c.country_code = cc2000.country_code
        AND cc2000.year = 2000

    INNER JOIN clean_cooking_access cc2023
        ON c.country_code = cc2023.country_code
        AND cc2023.year = 2023

    WHERE e2000.access_total IS NOT NULL
      AND e2023.access_total IS NOT NULL
      AND cc2000.access_total IS NOT NULL
      AND cc2023.access_total IS NOT NULL
)

SELECT
    COUNT(*) AS total_countries,

    SUM(
        CASE
            WHEN electricity_change_pp > cooking_change_pp
            THEN 1 ELSE 0
        END
    ) AS electricity_faster,

    SUM(
        CASE
            WHEN electricity_change_pp < cooking_change_pp
            THEN 1 ELSE 0
        END
    ) AS cooking_faster,

    SUM(
        CASE
            WHEN electricity_change_pp = cooking_change_pp
            THEN 1 ELSE 0
        END
    ) AS equal_progress

FROM country_progress;

-- -----------------------------------------------------
-- 37: ELECTRICITY ACCESS GAP CLOSURE (2000-2024)
-- -----------------------------------------------------

SELECT
    c.country_name,

    e2000.access_total AS access_2000,
    e2024.access_total AS access_2024,

    ROUND(
        e2024.access_total - e2000.access_total,
        2
    ) AS improvement_pp,

    ROUND(
        (
            (e2024.access_total - e2000.access_total)
            / NULLIF(100 - e2000.access_total, 0)
        ) * 100,
        2
    ) AS gap_closed_pct

FROM countries c

INNER JOIN electricity_access e2000
    ON c.country_code = e2000.country_code
    AND e2000.year = 2000

INNER JOIN electricity_access e2024
    ON c.country_code = e2024.country_code
    AND e2024.year = 2024

WHERE e2000.access_total IS NOT NULL
  AND e2024.access_total IS NOT NULL

ORDER BY gap_closed_pct DESC;


-- -----------------------------------------------------
-- 38: COMPARE RURAL-URBAN GAPS BY DATA COVERAGE
-- -----------------------------------------------------
WITH country_coverage AS (

    SELECT
        c.country_code,
        c.country_name,

        e2000.access_rural AS rural_2000,
        e2000.access_urban AS urban_2000,

        e2024.access_rural AS rural_2024,
        e2024.access_urban AS urban_2024

    FROM countries c

    LEFT JOIN electricity_access e2000
        ON c.country_code = e2000.country_code
        AND e2000.year = 2000

    LEFT JOIN electricity_access e2024
        ON c.country_code = e2024.country_code
        AND e2024.year = 2024
),

coverage_groups AS (

    SELECT
        country_name,

        ROUND(
            urban_2024 - rural_2024,
            2
        ) AS gap_2024,

        CASE
            WHEN rural_2000 IS NOT NULL
             AND urban_2000 IS NOT NULL
                THEN 'Balanced comparison'

            ELSE 'Excluded from balanced comparison'
        END AS coverage_group

    FROM country_coverage

    WHERE rural_2024 IS NOT NULL
      AND urban_2024 IS NOT NULL
)

SELECT
    coverage_group,

    COUNT(*) AS countries,

    ROUND(
        AVG(gap_2024),
        2
    ) AS avg_gap_2024

FROM coverage_groups

GROUP BY coverage_group;


-- -----------------------------------------------------
-- 39: IDENTIFY COUNTRIES EXCLUDED
-- FROM THE BALANCED RURAL-URBAN COMPARISON
-- -----------------------------------------------------
SELECT
    c.country_name,
    e2024.access_urban,
    e2024.access_rural,

    ROUND(
        e2024.access_urban - e2024.access_rural,
        2
    ) AS gap_2024

FROM countries c

LEFT JOIN electricity_access e2000
    ON c.country_code = e2000.country_code
    AND e2000.year = 2000

INNER JOIN electricity_access e2024
    ON c.country_code = e2024.country_code
    AND e2024.year = 2024

WHERE e2024.access_urban IS NOT NULL
  AND e2024.access_rural IS NOT NULL

  AND (
      e2000.access_urban IS NULL
      OR e2000.access_rural IS NULL
  )

ORDER BY gap_2024 DESC;


-- -----------------------------------------------------
-- STEP 58.7: PERSISTENTLY LOW ELECTRICITY ACCESS
-- 2000 VS 2024
-- -----------------------------------------------------
WITH electricity_change AS (

    SELECT
        c.country_name,

        e2000.access_total AS access_2000,

        e2024.access_total AS access_2024,

        ROUND(
            e2024.access_total - e2000.access_total,
            2
        ) AS change_pp

    FROM countries c

    INNER JOIN electricity_access e2000
        ON c.country_code = e2000.country_code
        AND e2000.year = 2000

    INNER JOIN electricity_access e2024
        ON c.country_code = e2024.country_code
        AND e2024.year = 2024

    WHERE e2000.access_total IS NOT NULL
      AND e2024.access_total IS NOT NULL
)

SELECT
    country_name,
    access_2000,
    access_2024,
    change_pp

FROM electricity_change

WHERE access_2024 < 25
  AND change_pp < 20

ORDER BY access_2024 ASC;



CREATE TABLE population (
    country_code CHAR(3) NOT NULL,
    year YEAR NOT NULL,
    population_total BIGINT NOT NULL,
    rural_population BIGINT NOT NULL,

    PRIMARY KEY (country_code, year),

    FOREIGN KEY (country_code)
        REFERENCES countries(country_code),

    CHECK (population_total > 0),
    CHECK (rural_population >= 0),
    CHECK (rural_population <= population_total)
);