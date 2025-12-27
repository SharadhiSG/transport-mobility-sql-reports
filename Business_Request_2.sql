SELECT
    dc.city_name AS city_name,
    dd.month_name AS month_name,
    at.actual_trips,
    mt.total_target_trips AS target_trips,
    CASE
        WHEN at.actual_trips > mt.total_target_trips THEN 'Above Target'
        ELSE 'Below Target'
    END AS performance_status,
    ROUND((at.actual_trips - mt.total_target_trips) * 100.0 / NULLIF(mt.total_target_trips, 0), 2) AS pct_difference
FROM targets_db.monthly_target_trips mt
JOIN trips_db.dim_city dc ON mt.city_id = dc.city_id
JOIN trips_db.dim_date dd ON mt.month = dd.start_of_month
JOIN (
    SELECT
        city_id,
        DATE_FORMAT(date, '%Y-%m-01') AS month_id,
        COUNT(trip_id) AS actual_trips
    FROM trips_db.fact_trips
    GROUP BY city_id, month_id
) at ON at.city_id = mt.city_id AND at.month_id = dd.start_of_month;
