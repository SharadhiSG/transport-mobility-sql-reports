SELECT
    dc.city_name AS city_name,
    COUNT(ft.trip_id) AS total_trips,
    AVG(ft.fare_amount / NULLIF(ft.distance_travelled_km, 0)) AS avg_fare_per_km,
    AVG(ft.fare_amount) AS avg_fare_per_trip,
    ROUND(COUNT(ft.trip_id) * 100.0 / (SELECT COUNT(*) FROM trips_db.fact_trips), 2) AS pct_contribution_to_total_trips
FROM trips_db.fact_trips ft
JOIN trips_db.dim_city dc ON ft.city_id = dc.city_id
GROUP BY dc.city_name;


SELECT count(*) FROM trips_db.fact_trips;
