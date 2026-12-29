-- author: Logan Rosell

-- clear tables with old names if needed
DROP TABLE IF EXISTS county_population;
drop table if exists county_gdp;
DROP TABLE IF EXISTS data_centers;

-- ===========================================================
-- Check row counts across all db tables
-- ===========================================================

SELECT 'public.us_counties' AS table_name, COUNT(*) AS row_count FROM public.us_counties
UNION ALL SELECT 'public.air_quality',              COUNT(*) FROM public.air_quality
UNION ALL SELECT 'public.business_patterns',        COUNT(*) FROM public.business_patterns
UNION ALL SELECT 'public.naics_code_look_up',       COUNT(*) FROM public.naics_code_look_up
UNION ALL SELECT 'public.gdp',                      COUNT(*) FROM public.gdp
UNION ALL SELECT 'public.personal_income',          COUNT(*) FROM public.personal_income
UNION ALL SELECT 'public.population',               COUNT(*) FROM public.population
UNION ALL SELECT 'public.res_construction_permits', COUNT(*) FROM public.res_construction_permits
UNION ALL SELECT 'public.unemployment',             COUNT(*) FROM public.unemployment
UNION ALL SELECT 'public.naics_518_establishments', COUNT(*) FROM public.naics_518_establishments
UNION ALL SELECT 'transformed.us_counties_spatial',          COUNT(*) FROM transformed.us_counties_spatial
UNION ALL SELECT 'transformed.air_quality',                  COUNT(*) FROM transformed.air_quality
UNION ALL SELECT 'transformed.business_patterns',            COUNT(*) FROM transformed.business_patterns
UNION ALL SELECT 'transformed.gdp',                          COUNT(*) FROM transformed.gdp
UNION ALL SELECT 'transformed.personal_income',              COUNT(*) FROM transformed.personal_income
UNION ALL SELECT 'transformed.res_construction_permits',     COUNT(*) FROM transformed.res_construction_permits
UNION ALL SELECT 'transformed.unemployment',                 COUNT(*) FROM transformed.unemployment
UNION ALL SELECT 'transformed.naics_518_establishments',     COUNT(*) FROM transformed.naics_518_establishments
UNION ALL SELECT 'transformed.county_buffer_overlap_50mi',   COUNT(*) FROM transformed.county_buffer_overlap_50mi
UNION ALL SELECT 'transformed.naics_518_nearby_estabs_50mi', COUNT(*) FROM transformed.naics_518_nearby_estabs_50mi;

-- ===========================================================
-- Check all tables for null values
-- ===========================================================

SELECT 'public.us_counties'                       AS table_name, COUNT(*) FILTER (WHERE NOT (t IS NOT NULL)) AS rows_with_null, SUM(jsonb_array_length(jsonb_path_query_array(to_jsonb(t), '$.* ? (@ == null)'))) AS total_nulls FROM public.us_counties AS t
UNION ALL SELECT 'public.air_quality',                      COUNT(*) FILTER (WHERE NOT (t IS NOT NULL)), SUM(jsonb_array_length(jsonb_path_query_array(to_jsonb(t), '$.* ? (@ == null)'))) FROM public.air_quality AS t
UNION ALL SELECT 'public.business_patterns',                COUNT(*) FILTER (WHERE NOT (t IS NOT NULL)), SUM(jsonb_array_length(jsonb_path_query_array(to_jsonb(t), '$.* ? (@ == null)'))) FROM public.business_patterns AS t
UNION ALL SELECT 'public.naics_code_look_up',               COUNT(*) FILTER (WHERE NOT (t IS NOT NULL)), SUM(jsonb_array_length(jsonb_path_query_array(to_jsonb(t), '$.* ? (@ == null)'))) FROM public.naics_code_look_up AS t
UNION ALL SELECT 'public.gdp',                              COUNT(*) FILTER (WHERE NOT (t IS NOT NULL)), SUM(jsonb_array_length(jsonb_path_query_array(to_jsonb(t), '$.* ? (@ == null)'))) FROM public.gdp AS t
UNION ALL SELECT 'public.personal_income',                  COUNT(*) FILTER (WHERE NOT (t IS NOT NULL)), SUM(jsonb_array_length(jsonb_path_query_array(to_jsonb(t), '$.* ? (@ == null)'))) FROM public.personal_income AS t
UNION ALL SELECT 'public.population',                       COUNT(*) FILTER (WHERE NOT (t IS NOT NULL)), SUM(jsonb_array_length(jsonb_path_query_array(to_jsonb(t), '$.* ? (@ == null)'))) FROM public.population AS t
UNION ALL SELECT 'public.res_construction_permits',         COUNT(*) FILTER (WHERE NOT (t IS NOT NULL)), SUM(jsonb_array_length(jsonb_path_query_array(to_jsonb(t), '$.* ? (@ == null)'))) FROM public.res_construction_permits AS t
UNION ALL SELECT 'public.unemployment',                     COUNT(*) FILTER (WHERE NOT (t IS NOT NULL)), SUM(jsonb_array_length(jsonb_path_query_array(to_jsonb(t), '$.* ? (@ == null)'))) FROM public.unemployment AS t
UNION ALL SELECT 'public.naics_518_establishments',         COUNT(*) FILTER (WHERE NOT (t IS NOT NULL)), SUM(jsonb_array_length(jsonb_path_query_array(to_jsonb(t), '$.* ? (@ == null)'))) FROM public.naics_518_establishments AS t
UNION ALL SELECT 'transformed.us_counties_spatial',         COUNT(*) FILTER (WHERE NOT (t IS NOT NULL)), SUM(jsonb_array_length(jsonb_path_query_array(to_jsonb(t), '$.* ? (@ == null)'))) FROM transformed.us_counties_spatial AS t
UNION ALL SELECT 'transformed.air_quality',                 COUNT(*) FILTER (WHERE NOT (t IS NOT NULL)), SUM(jsonb_array_length(jsonb_path_query_array(to_jsonb(t), '$.* ? (@ == null)'))) FROM transformed.air_quality AS t
UNION ALL SELECT 'transformed.business_patterns',           COUNT(*) FILTER (WHERE NOT (t IS NOT NULL)), SUM(jsonb_array_length(jsonb_path_query_array(to_jsonb(t), '$.* ? (@ == null)'))) FROM transformed.business_patterns AS t
UNION ALL SELECT 'transformed.gdp',                         COUNT(*) FILTER (WHERE NOT (t IS NOT NULL)), SUM(jsonb_array_length(jsonb_path_query_array(to_jsonb(t), '$.* ? (@ == null)'))) FROM transformed.gdp AS t
UNION ALL SELECT 'transformed.personal_income',             COUNT(*) FILTER (WHERE NOT (t IS NOT NULL)), SUM(jsonb_array_length(jsonb_path_query_array(to_jsonb(t), '$.* ? (@ == null)'))) FROM transformed.personal_income AS t
UNION ALL SELECT 'transformed.res_construction_permits',    COUNT(*) FILTER (WHERE NOT (t IS NOT NULL)), SUM(jsonb_array_length(jsonb_path_query_array(to_jsonb(t), '$.* ? (@ == null)'))) FROM transformed.res_construction_permits AS t
UNION ALL SELECT 'transformed.unemployment',                COUNT(*) FILTER (WHERE NOT (t IS NOT NULL)), SUM(jsonb_array_length(jsonb_path_query_array(to_jsonb(t), '$.* ? (@ == null)'))) FROM transformed.unemployment AS t
UNION ALL SELECT 'transformed.naics_518_establishments',    COUNT(*) FILTER (WHERE NOT (t IS NOT NULL)), SUM(jsonb_array_length(jsonb_path_query_array(to_jsonb(t), '$.* ? (@ == null)'))) FROM transformed.naics_518_establishments AS t
UNION ALL SELECT 'transformed.county_buffer_overlap_50mi',  COUNT(*) FILTER (WHERE NOT (t IS NOT NULL)), SUM(jsonb_array_length(jsonb_path_query_array(to_jsonb(t), '$.* ? (@ == null)'))) FROM transformed.county_buffer_overlap_50mi AS t
UNION ALL SELECT 'transformed.naics_518_nearby_estabs_50mi',COUNT(*) FILTER (WHERE NOT (t IS NOT NULL)), SUM(jsonb_array_length(jsonb_path_query_array(to_jsonb(t), '$.* ? (@ == null)'))) FROM transformed.naics_518_nearby_estabs_50mi AS t
ORDER BY table_name;

-- ===========================================================
-- Independent city checks
-- ===========================================================

-- Coverage of each table: a full county x year grid has rows_vs_full_grid = 0
SELECT 'public.us_counties' AS table_name, COUNT(DISTINCT county_id) AS counties, NULL::bigint AS min_year, NULL::bigint AS max_year, COUNT(*) AS row_count, COUNT(*) - COUNT(DISTINCT county_id) AS rows_vs_full_grid FROM public.us_counties
UNION ALL SELECT 'public.air_quality',              COUNT(DISTINCT county_id), MIN(year), MAX(year), COUNT(*), COUNT(*) - COUNT(DISTINCT county_id) * (MAX(year) - MIN(year) + 1) FROM public.air_quality
UNION ALL SELECT 'public.business_patterns',        COUNT(DISTINCT county_id), MIN(year), MAX(year), COUNT(*), COUNT(*) - COUNT(DISTINCT county_id) * (MAX(year) - MIN(year) + 1) * COUNT(DISTINCT naics_industry_code) FROM public.business_patterns
UNION ALL SELECT 'public.gdp',                      COUNT(DISTINCT county_id), MIN(year), MAX(year), COUNT(*), COUNT(*) - COUNT(DISTINCT county_id) * (MAX(year) - MIN(year) + 1) FROM public.gdp
UNION ALL SELECT 'public.personal_income',          COUNT(DISTINCT county_id), MIN(year), MAX(year), COUNT(*), COUNT(*) - COUNT(DISTINCT county_id) * (MAX(year) - MIN(year) + 1) FROM public.personal_income
UNION ALL SELECT 'public.population',               COUNT(DISTINCT county_id), MIN(year), MAX(year), COUNT(*), COUNT(*) - COUNT(DISTINCT county_id) * (MAX(year) - MIN(year) + 1) FROM public.population
UNION ALL SELECT 'public.res_construction_permits', COUNT(DISTINCT county_id), MIN(year), MAX(year), COUNT(*), COUNT(*) - COUNT(DISTINCT county_id) * (MAX(year) - MIN(year) + 1) FROM public.res_construction_permits
UNION ALL SELECT 'public.unemployment',             COUNT(DISTINCT county_id), MIN(year), MAX(year), COUNT(*), COUNT(*) - COUNT(DISTINCT county_id) * (MAX(year) - MIN(year) + 1) FROM public.unemployment
UNION ALL SELECT 'public.naics_518_establishments', COUNT(DISTINCT county_id), MIN(year), MAX(year), COUNT(*), COUNT(*) - COUNT(DISTINCT county_id) * (MAX(year) - MIN(year) + 1) FROM public.naics_518_establishments
ORDER BY table_name;

-- Rows per table for each independent city BEA reports separately from any county
WITH standalone_cities (county_id, city_name) AS (
    VALUES
        ('24510', 'Baltimore city, MD'),
        ('29510', 'St. Louis city, MO'),
        ('32510', 'Carson City, NV'),
        ('51510', 'Alexandria city, VA'),
        ('51550', 'Chesapeake city, VA'),
        ('51650', 'Hampton city, VA'),
        ('51700', 'Newport News city, VA'),
        ('51710', 'Norfolk city, VA'),
        ('51740', 'Portsmouth city, VA'),
        ('51760', 'Richmond city, VA'),
        ('51770', 'Roanoke city, VA'),
        ('51800', 'Suffolk city, VA'),
        ('51810', 'Virginia Beach city, VA')
)
SELECT
    s.county_id,
    s.city_name,
    (SELECT COUNT(*) FROM public.us_counties t              WHERE t.county_id = s.county_id) AS us_counties,
    (SELECT COUNT(*) FROM public.air_quality t              WHERE t.county_id = s.county_id) AS air_quality,
    (SELECT COUNT(*) FROM public.business_patterns t        WHERE t.county_id = s.county_id) AS business_patterns,
    (SELECT COUNT(*) FROM public.gdp t                      WHERE t.county_id = s.county_id) AS gdp,
    (SELECT COUNT(*) FROM public.personal_income t          WHERE t.county_id = s.county_id) AS personal_income,
    (SELECT COUNT(*) FROM public.population t               WHERE t.county_id = s.county_id) AS population,
    (SELECT COUNT(*) FROM public.res_construction_permits t WHERE t.county_id = s.county_id) AS res_construction_permits,
    (SELECT COUNT(*) FROM public.unemployment t             WHERE t.county_id = s.county_id) AS unemployment,
    (SELECT COUNT(*) FROM public.naics_518_establishments t WHERE t.county_id = s.county_id) AS naics_518_establishments
FROM standalone_cities AS s
ORDER BY s.county_id;

-- Totals (all years) for each county that currently absorbs a standalone city, combined with that city.
-- Splitting a city out of its parent should leave each group total unchanged.
WITH city_groups (county_id, group_id) AS (
    VALUES
        ('24005', '24005'), ('24510', '24005'),
        ('29189', '29189'), ('29510', '29189'),
        ('32005', '32005'), ('32510', '32005'),
        ('51013', '51013'), ('51510', '51013'),
        ('51087', '51087'), ('51760', '51087'),
        ('51095', '51095'), ('51650', '51095'), ('51700', '51095'), ('51710', '51095'), ('51740', '51095'),
        ('51131', '51131'), ('51550', '51131'), ('51800', '51131'), ('51810', '51131'),
        ('51161', '51161'), ('51770', '51161')
)
SELECT
    g.group_id,
    c.county_name AS group_parent_name,
    (SELECT SUM(t.population)                           FROM public.population t               JOIN city_groups x USING (county_id) WHERE x.group_id = g.group_id) AS population,
    (SELECT SUM(t.real_gdp_2017_dollars_thousands)      FROM public.gdp t                      JOIN city_groups x USING (county_id) WHERE x.group_id = g.group_id) AS real_gdp_2017_dollars_thousands,
    (SELECT SUM(t.current_gdp_dollars_thousands)        FROM public.gdp t                      JOIN city_groups x USING (county_id) WHERE x.group_id = g.group_id) AS current_gdp_dollars_thousands,
    (SELECT SUM(t.personal_income_thousands_of_dollars) FROM public.personal_income t          JOIN city_groups x USING (county_id) WHERE x.group_id = g.group_id) AS personal_income_thousands_of_dollars,
    (SELECT SUM(t.civilian_labor_force)                 FROM public.unemployment t             JOIN city_groups x USING (county_id) WHERE x.group_id = g.group_id) AS civilian_labor_force,
    (SELECT SUM(t.all_permits)                          FROM public.res_construction_permits t JOIN city_groups x USING (county_id) WHERE x.group_id = g.group_id) AS all_permits,
    (SELECT SUM(t.tot_establishment_count)              FROM public.business_patterns t        JOIN city_groups x USING (county_id) WHERE x.group_id = g.group_id) AS tot_establishment_count,
    (SELECT SUM(t.estabs)                               FROM public.naics_518_establishments t JOIN city_groups x USING (county_id) WHERE x.group_id = g.group_id) AS naics_518_estabs
FROM (SELECT DISTINCT group_id FROM city_groups) AS g
LEFT JOIN public.us_counties AS c ON c.county_id = g.group_id
ORDER BY g.group_id;

-- ===========================================================
-- Check for duplicates in composite keys across all db tables
-- ===========================================================

--air_quality
SELECT
  year,
  county_id,
  COUNT(*) AS dup_count
FROM air_quality
GROUP BY year, county_id
HAVING COUNT(*) > 1;

--business_patterns
SELECT
  year,
  county_id,
  naics_industry_code,
  COUNT(*) AS dup_count
FROM business_patterns
GROUP BY year, county_id, naics_industry_code
HAVING COUNT(*) > 1;

--county_distances_lookup
SELECT
  county_id,
  county_id_2,
  COUNT(*) AS dup_count
FROM county_distances_lookup
GROUP BY county_id, county_id_2
HAVING COUNT(*) > 1;

--gdp
SELECT
  year,
  county_id,
  COUNT(*) AS dup_count
FROM gdp
GROUP BY year, county_id
HAVING COUNT(*) > 1;

--naics_518_establishments
SELECT
  year,
  county_id,
  COUNT(*) AS dup_count
FROM naics_518_establishments
GROUP BY year, county_id
HAVING COUNT(*) > 1;

--naics_code_look_up
SELECT
  sector,
  COUNT(*) AS dup_count
FROM naics_code_look_up
GROUP BY sector
HAVING COUNT(*) > 1;

--personal_income
SELECT
  year,
  county_id,
  COUNT(*) AS dup_count
FROM personal_income
GROUP BY year, county_id
HAVING COUNT(*) > 1;

--population
SELECT
  year,
  county_id,
  COUNT(*) AS dup_count
FROM population
GROUP BY year, county_id
HAVING COUNT(*) > 1;

--res_construction_permits
SELECT
  year,
  county_id,
  COUNT(*) AS dup_count
FROM res_construction_permits
GROUP BY year, county_id
HAVING COUNT(*) > 1;

--unemployment
SELECT
  year,
  county_id,
  COUNT(*) AS dup_count
FROM unemployment
GROUP BY year, county_id
HAVING COUNT(*) > 1;

--us_counties
SELECT
  county_id,
  COUNT(*) AS dup_count
FROM us_counties
GROUP BY county_id
HAVING COUNT(*) > 1;

-- --data_centers
-- SELECT
--   data_center_id,
--   COUNT(*) AS dup_count
-- FROM data_centers
-- GROUP BY data_center_id
-- HAVING COUNT(*) > 1;

-- ========================================================
-- Check for records present in one table but not another
-- ========================================================

SELECT
  c.county_id
FROM us_counties AS c
LEFT JOIN air_quality AS a
ON c.county_id = a.county_id
WHERE a.county_id IS NULL;

SELECT *
FROM us_counties
WHERE county_id = '02013';

-- return number of unique counties in each dataset
SELECT 
    (SELECT COUNT(*) FROM us_counties) AS total_us_counties,
    (SELECT COUNT(DISTINCT county_id) FROM air_quality) AS air_quality_counties,
    (SELECT COUNT(DISTINCT county_id) FROM business_patterns) AS business_counties,
    (SELECT COUNT(DISTINCT county_id) FROM county_distances_lookup) AS county_dist,
    (SELECT COUNT(DISTINCT county_id) FROM gdp) AS gdp_counties,
    (SELECT COUNT(DISTINCT county_id) FROM naics_518_establishments) AS naics_518_counties,
    (SELECT COUNT(DISTINCT county_id) FROM personal_income) AS income_counties,
    (SELECT COUNT(DISTINCT county_id) FROM population) AS population_counties,
    (SELECT COUNT(DISTINCT county_id) FROM res_construction_permits) AS permit_counties,
    (SELECT COUNT(DISTINCT county_id) FROM unemployment) AS unemployment_counties;



-- return counties which do not appear in all datasets
SELECT DISTINCT 
    county_id,
    county_name,
    state,
    functional_status,
    fips_class_code
FROM us_counties
WHERE county_id IN (
    SELECT DISTINCT CAST(county_id AS varchar) FROM us_counties
    EXCEPT
    (
      SELECT DISTINCT CAST(county_id AS varchar) FROM us_counties
      INTERSECT 
      SELECT DISTINCT CAST(county_id AS varchar) FROM air_quality
      INTERSECT 
      SELECT DISTINCT CAST(county_id AS varchar) FROM business_patterns
      INTERSECT
      SELECT DISTINCT CAST(county_id AS varchar) FROM county_distances_lookup
      INTERSECT
      SELECT DISTINCT CAST(county_id AS varchar) FROM population
      INTERSECT 
      SELECT DISTINCT CAST(county_id AS varchar) FROM gdp
      INTERSECT
      SELECT DISTINCT CAST(county_id AS varchar) FROM personal_income
      INTERSECT
      SELECT DISTINCT CAST(county_id AS varchar) FROM res_construction_permits
      INTERSECT
      SELECT DISTINCT CAST(county_id AS varchar) FROM unemployment
    )
);


-- Check for missing counties in air_quality in 2020
SELECT DISTINCT 
    county_id,
    county_name,
    state,
    functional_status,
    fips_class_code
FROM us_counties
WHERE CAST(county_id AS varchar) IN (
    SELECT CAST(county_id AS varchar) FROM us_counties
    EXCEPT
    SELECT CAST(county_id AS varchar) FROM air_quality WHERE year = 2020
);

-- For each county which is not present in all tables, show which specific tables it is missing from
WITH county_presence AS (
    SELECT 
        c.county_id,
        c.county_name,
        c.state,
        c.functional_status,
        c.fips_class_code,
        -- Check presence in each table (1 if exists, 0 if missing)
        CASE WHEN aq.county_id IS NOT NULL THEN 1 ELSE 0 END AS in_air_quality,
        CASE WHEN bp.county_id IS NOT NULL THEN 1 ELSE 0 END AS in_business_patterns,
        CASE WHEN cdl.county_id IS NOT NULL THEN 1 ELSE 0 END AS in_county_dist,
        CASE WHEN p.county_id  IS NOT NULL THEN 1 ELSE 0 END AS in_population,
        CASE WHEN g.county_id  IS NOT NULL THEN 1 ELSE 0 END AS in_gdp,
        CASE WHEN pi.county_id IS NOT NULL THEN 1 ELSE 0 END AS in_personal_income,
        CASE WHEN rcp.county_id IS NOT NULL THEN 1 ELSE 0 END AS in_res_construction_permits,
        CASE WHEN u.county_id  IS NOT NULL THEN 1 ELSE 0 END AS in_unemployment
    FROM us_counties c
    LEFT JOIN (SELECT DISTINCT CAST(county_id AS varchar) AS county_id FROM air_quality) aq 
        ON CAST(c.county_id AS varchar) = aq.county_id
    LEFT JOIN (SELECT DISTINCT CAST(county_id AS varchar) AS county_id FROM business_patterns) bp 
        ON CAST(c.county_id AS varchar) = bp.county_id
    LEFT JOIN (SELECT DISTINCT CAST(county_id AS varchar) AS county_id FROM county_distances_lookup) cdl 
        ON CAST(c.county_id AS varchar) = cdl.county_id
    LEFT JOIN (SELECT DISTINCT CAST(county_id AS varchar) AS county_id FROM population) p 
        ON CAST(c.county_id AS varchar) = p.county_id
    LEFT JOIN (SELECT DISTINCT CAST(county_id AS varchar) AS county_id FROM gdp) g 
        ON CAST(c.county_id AS varchar) = g.county_id
    LEFT JOIN (SELECT DISTINCT CAST(county_id AS varchar) AS county_id FROM personal_income) pi 
        ON CAST(c.county_id AS varchar) = pi.county_id
    LEFT JOIN (SELECT DISTINCT CAST(county_id AS varchar) AS county_id FROM res_construction_permits) rcp 
        ON CAST(c.county_id AS varchar) = rcp.county_id
    LEFT JOIN (SELECT DISTINCT CAST(county_id AS varchar) AS county_id FROM unemployment) u 
        ON CAST(c.county_id AS varchar) = u.county_id
),
scored_presence AS (
    SELECT 
        *,
        -- Sum the individual flags to get the total row score
        (in_air_quality + 
         in_business_patterns + 
         in_county_dist +
         in_population + 
         in_gdp + 
         in_personal_income + 
         in_res_construction_permits + 
         in_unemployment) AS total_tables_present
    FROM county_presence
)
SELECT *
FROM scored_presence
WHERE total_tables_present < 7
ORDER BY total_tables_present ASC, state, county_name;




-- ================================================
-- Check range of years covered by each table
-- ================================================

SELECT 
  (SELECT MAX(year) FROM air_quality) AS air_quality_max_year,
  (SELECT MIN(year) FROM air_quality) AS air_quality_min_year,
  (SELECT MAX(year) FROM business_patterns) AS business_patterns_max_year,
  (SELECT MIN(year) FROM business_patterns) AS business_patterns_min_year,
  (SELECT MAX(year) FROM naics_518_establishments) AS naics_518_establishments_max_year,
  (SELECT MIN(year) FROM naics_518_establishments) AS naics_518_establishments_min_year,
  (SELECT MAX(year) FROM population) AS population_max_year,
  (SELECT MIN(year) FROM population) AS population_min_year,
  (SELECT MAX(year) FROM gdp) AS gdp_max_year,
  (SELECT MIN(year) FROM gdp) AS gdp_min_year,
  (SELECT MAX(year) FROM personal_income) AS personal_income_max_year,
  (SELECT MIN(year) FROM personal_income) AS personal_income_min_year,
  (SELECT MAX(year) FROM res_construction_permits) AS res_construction_permits_max_year,
  (SELECT MIN(year) FROM res_construction_permits) AS res_construction_permits_min_year,
  (SELECT MAX(year) FROM unemployment) AS unemployment_max_year,
  (SELECT MIN(year) FROM unemployment) AS unemployment_min_year;


-- ================================================

-- Check for county_ids which appear in air_quality but not in us_counties table
SELECT DISTINCT 
    county_id
FROM air_quality
WHERE county_id IN (
    SELECT DISTINCT CAST(county_id AS varchar) FROM air_quality
    EXCEPT
    (
      SELECT DISTINCT CAST(county_id AS varchar) FROM us_counties
    )
);

-- Check for county_ids which appear in business_patterns but not in us_counties table
SELECT DISTINCT 
    county_id
FROM business_patterns
WHERE county_id IN (
    SELECT DISTINCT CAST(county_id AS varchar) FROM business_patterns
    EXCEPT
    (
      SELECT DISTINCT CAST(county_id AS varchar) FROM us_counties
    )
);

-- Check for county_ids which appear in county_distances_lookup but not in us_counties table
SELECT DISTINCT 
    county_id
FROM county_distances_lookup
WHERE county_id IN (
    SELECT DISTINCT CAST(county_id AS varchar) FROM county_distances_lookup
    EXCEPT
    (
      SELECT DISTINCT CAST(county_id AS varchar) FROM us_counties
    )
);

-- Check for county_ids which appear in gdp but not in us_counties table
SELECT DISTINCT 
    county_id
FROM gdp
WHERE county_id IN (
    SELECT DISTINCT CAST(county_id AS varchar) FROM gdp
    EXCEPT
    (
      SELECT DISTINCT CAST(county_id AS varchar) FROM us_counties
    )
);

-- Check for county_ids which appear in naics_518_establishments but not in us_counties table
SELECT DISTINCT 
    county_id
FROM naics_518_establishments
WHERE county_id IN (
    SELECT DISTINCT CAST(county_id AS varchar) FROM naics_518_establishments
    EXCEPT
    (
      SELECT DISTINCT CAST(county_id AS varchar) FROM us_counties
    )
);

-- Check for county_ids which appear in personal_income but not in us_counties table
SELECT DISTINCT 
    county_id
FROM personal_income
WHERE county_id IN (
    SELECT DISTINCT CAST(county_id AS varchar) FROM personal_income
    EXCEPT
    (
      SELECT DISTINCT CAST(county_id AS varchar) FROM us_counties
    )
);

-- Check for county_ids which appear in population but not in us_counties table
SELECT DISTINCT 
    county_id
FROM population
WHERE county_id IN (
    SELECT DISTINCT CAST(county_id AS varchar) FROM population
    EXCEPT
    (
      SELECT DISTINCT CAST(county_id AS varchar) FROM us_counties
    )
);

-- Check for county_ids which appear in res_construction_permits but not in us_counties table
SELECT DISTINCT 
    county_id
FROM res_construction_permits
WHERE county_id IN (
    SELECT DISTINCT CAST(county_id AS varchar) FROM res_construction_permits
    EXCEPT
    (
      SELECT DISTINCT CAST(county_id AS varchar) FROM us_counties
    )
);

-- Check for county_ids which appear in unemployment but not in us_counties table
SELECT DISTINCT 
    county_id
FROM unemployment
WHERE county_id IN (
    SELECT DISTINCT CAST(county_id AS varchar) FROM unemployment
    EXCEPT
    (
      SELECT DISTINCT CAST(county_id AS varchar) FROM us_counties
    )
);