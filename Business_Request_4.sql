WITH city_new AS (
    SELECT
        dc.city_name AS city_name,
        SUM(fs.new_passengers) AS total_new_passengers
    FROM trips_db.fact_passenger_summary fs
    JOIN trips_db.dim_city dc ON fs.city_id = dc.city_id
    GROUP BY dc.city_name
),
ranked AS (
    SELECT
        city_name,
        total_new_passengers,
        RANK() OVER (ORDER BY total_new_passengers DESC) AS rnk_high,
        RANK() OVER (ORDER BY total_new_passengers ASC)  AS rnk_low
    FROM city_new
)
SELECT
    city_name,
    total_new_passengers,
    CASE
        WHEN rnk_high <= 3 THEN 'Top 3'
        WHEN rnk_low  <= 3 THEN 'Bottom 3'
    END AS city_category
FROM ranked
WHERE rnk_high <= 3 OR rnk_low <= 3
ORDER BY city_category, total_new_passengers DESC;
