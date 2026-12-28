============================================================
 Project: Train Punctuality Data Warehouse
 Database: Oracle SQL / Oracle APEX
 Description: Analytical queries for train delay analysis
============================================================


-- 01. Total Journey Delay Statistics --

SELECT
    COUNT(*) AS total_journeys,
    SUM(delay_minutes) AS total_delay_minutes,
    ROUND(AVG(delay_minutes), 2) AS avg_delay_minutes,
    MIN(delay_minutes) AS min_delay_minutes,
    MAX(delay_minutes) AS max_delay_minutes
FROM FactTrainJourney;


-- 02. Route Delay Analysis --

SELECT
    r.origin_station,
    r.destination_station,
    COUNT(*) AS total_journeys,
    ROUND(AVG(f.delay_minutes), 2) AS avg_delay_minutes
FROM FactTrainJourney f
JOIN DimRoute r
    ON f.route_id = r.route_id
GROUP BY
    r.origin_station,
    r.destination_station
ORDER BY avg_delay_minutes DESC;


-- 03. Operator Delay Analysis --

SELECT
    o.operator_name,
    COUNT(*) AS total_journeys,
    SUM(f.delay_minutes) AS total_delay_minutes,
    ROUND(AVG(f.delay_minutes), 2) AS avg_delay_minutes
FROM FactTrainJourney f
JOIN DimOperator o
    ON f.operator_id = o.operator_id
GROUP BY o.operator_name
ORDER BY avg_delay_minutes DESC;


-- 04. Weather Delay Analysis --

SELECT
    w.weather_condition,
    COUNT(*) AS total_journeys,
    SUM(f.delay_minutes) AS total_delay_minutes,
    ROUND(AVG(f.delay_minutes), 2) AS avg_delay_minutes,
    MAX(f.delay_minutes) AS max_delay_minutes
FROM FactTrainJourney f
JOIN DimWeather w
    ON f.weather_id = w.weather_id
GROUP BY w.weather_condition
ORDER BY avg_delay_minutes DESC;


-- 05. Monthly Delay Analysis --

SELECT
    d.year,
    d.month,
    d.month_name,
    COUNT(*) AS total_journeys,
    SUM(f.delay_minutes) AS total_delay_minutes,
    ROUND(AVG(f.delay_minutes), 2) AS avg_delay_minutes
FROM FactTrainJourney f
JOIN DimDate d
    ON f.date_id = d.date_id
GROUP BY
    d.year,
    d.month,
    d.month_name
ORDER BY
    d.year,
    d.month;


-- 06. Day-of-Week Delay Analysis --

SELECT
    d.day_of_week,
    COUNT(*) AS total_journeys,
    SUM(f.delay_minutes) AS total_delay_minutes,
    ROUND(AVG(f.delay_minutes), 2) AS avg_delay_minutes,
    MAX(f.delay_minutes) AS max_delay_minutes
FROM FactTrainJourney f
JOIN DimDate d
    ON f.date_id = d.date_id
GROUP BY d.day_of_week
ORDER BY avg_delay_minutes DESC;


-- 07. Delay Severity Analysis --

SELECT
    CASE
        WHEN delay_minutes = 0 THEN 'On Time'
        WHEN delay_minutes BETWEEN 1 AND 15 THEN 'Minor Delay'
        WHEN delay_minutes BETWEEN 16 AND 30 THEN 'Moderate Delay'
        WHEN delay_minutes > 30 THEN 'Severe Delay'
        ELSE 'Unknown'
    END AS delay_category,
    COUNT(*) AS total_journeys,
    SUM(delay_minutes) AS total_delay_minutes,
    ROUND(AVG(delay_minutes), 2) AS avg_delay_minutes
FROM FactTrainJourney
GROUP BY
    CASE
        WHEN delay_minutes = 0 THEN 'On Time'
        WHEN delay_minutes BETWEEN 1 AND 15 THEN 'Minor Delay'
        WHEN delay_minutes BETWEEN 16 AND 30 THEN 'Moderate Delay'
        WHEN delay_minutes > 30 THEN 'Severe Delay'
        ELSE 'Unknown'
    END
ORDER BY avg_delay_minutes DESC;


-- 08. Route Delay Ranking Using DENSE_RANK --

SELECT
    r.origin_station,
    r.destination_station,
    COUNT(*) AS total_journeys,
    ROUND(AVG(f.delay_minutes), 2) AS avg_delay_minutes,
    DENSE_RANK() OVER (
        ORDER BY AVG(f.delay_minutes) DESC
    ) AS delay_rank
FROM FactTrainJourney f
JOIN DimRoute r
    ON f.route_id = r.route_id
GROUP BY
    r.origin_station,
    r.destination_station
ORDER BY delay_rank;


-- 09. Delay Percentage Analysis Using CTE --

WITH DelayCategories AS (
    SELECT
        CASE
            WHEN delay_minutes = 0 THEN 'On Time'
            WHEN delay_minutes BETWEEN 1 AND 15 THEN 'Minor Delay'
            WHEN delay_minutes BETWEEN 16 AND 30 THEN 'Moderate Delay'
            WHEN delay_minutes > 30 THEN 'Severe Delay'
            ELSE 'Unknown'
        END AS delay_category
    FROM FactTrainJourney
)
SELECT
    delay_category,
    COUNT(*) AS total_journeys,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS journey_percentage
FROM DelayCategories
GROUP BY delay_category
ORDER BY journey_percentage DESC;


-- 10. Multidimensional Journey Analysis --

SELECT
    d.year,
    d.month_name,
    r.origin_station,
    r.destination_station,
    o.operator_name,
    w.weather_condition,
    COUNT(*) AS total_journeys,
    SUM(f.delay_minutes) AS total_delay_minutes,
    ROUND(AVG(f.delay_minutes), 2) AS avg_delay_minutes
FROM FactTrainJourney f
JOIN DimDate d
    ON f.date_id = d.date_id
JOIN DimRoute r
    ON f.route_id = r.route_id
JOIN DimOperator o
    ON f.operator_id = o.operator_id
JOIN DimWeather w
    ON f.weather_id = w.weather_id
GROUP BY
    d.year,
    d.month_name,
    r.origin_station,
    r.destination_station,
    o.operator_name,
    w.weather_condition
ORDER BY avg_delay_minutes DESC;
