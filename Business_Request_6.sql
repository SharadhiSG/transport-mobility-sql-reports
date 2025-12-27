SELECT
    dc.city_name AS city_name,
    dd.month_name AS month_name,
    fs.total_passengers AS total_passengers,
    fs.repeat_passengers AS repeat_passengers,
    ROUND(fs.repeat_passengers * 100.0 / NULLIF(fs.total_passengers, 0), 2) AS monthly_repeat_passenger_rate
FROM trips_db.fact_passenger_summary fs
JOIN trips_db.dim_city dc ON fs.city_id = dc.city_id
JOIN trips_db.dim_date dd ON fs.month = dd.start_of_month
ORDER BY dc.city_name, dd.start_of_month;
