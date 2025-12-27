SELECT
    dc.city_name AS city_name,
    ROUND(SUM(CASE WHEN rtd.trip_count = 2 THEN rtd.repeat_passenger_count ELSE 0 END) * 100.0 
          / NULLIF(SUM(rtd.repeat_passenger_count), 0), 2) AS `2_Trips`,
    ROUND(SUM(CASE WHEN rtd.trip_count = 3 THEN rtd.repeat_passenger_count ELSE 0 END) * 100.0 
          / NULLIF(SUM(rtd.repeat_passenger_count), 0), 2) AS `3_Trips`,
    ROUND(SUM(CASE WHEN rtd.trip_count = 4 THEN rtd.repeat_passenger_count ELSE 0 END) * 100.0 
          / NULLIF(SUM(rtd.repeat_passenger_count), 0), 2) AS `4_Trips`,
    ROUND(SUM(CASE WHEN rtd.trip_count = 5 THEN rtd.repeat_passenger_count ELSE 0 END) * 100.0 
          / NULLIF(SUM(rtd.repeat_passenger_count), 0), 2) AS `5_Trips`,
    ROUND(SUM(CASE WHEN rtd.trip_count = 6 THEN rtd.repeat_passenger_count ELSE 0 END) * 100.0 
          / NULLIF(SUM(rtd.repeat_passenger_count), 0), 2) AS `6_Trips`,
    ROUND(SUM(CASE WHEN rtd.trip_count = 7 THEN rtd.repeat_passenger_count ELSE 0 END) * 100.0 
          / NULLIF(SUM(rtd.repeat_passenger_count), 0), 2) AS `7_Trips`,
    ROUND(SUM(CASE WHEN rtd.trip_count = 8 THEN rtd.repeat_passenger_count ELSE 0 END) * 100.0 
          / NULLIF(SUM(rtd.repeat_passenger_count), 0), 2) AS `8_Trips`,
    ROUND(SUM(CASE WHEN rtd.trip_count = 9 THEN rtd.repeat_passenger_count ELSE 0 END) * 100.0 
          / NULLIF(SUM(rtd.repeat_passenger_count), 0), 2) AS `9_Trips`,
    ROUND(SUM(CASE WHEN rtd.trip_count = 10 THEN rtd.repeat_passenger_count ELSE 0 END) * 100.0 
          / NULLIF(SUM(rtd.repeat_passenger_count), 0), 2) AS `10_Trips`
FROM trips_db.dim_repeat_trip_distribution rtd
JOIN trips_db.dim_city dc ON rtd.city_id = dc.city_id
GROUP BY dc.city_name;
