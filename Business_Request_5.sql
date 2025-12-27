WITH city_month_rev AS (
    SELECT
        dc.city_name AS city_name,
        DATE_FORMAT(ft.date, '%Y-%m-01') AS month_id,
        SUM(ft.fare_amount) AS revenue
    FROM trips_db.fact_trips ft
    JOIN trips_db.dim_city dc ON ft.city_id = dc.city_id
    GROUP BY dc.city_name, month_id
),
city_tot AS (
    SELECT
        city_name,
        SUM(revenue) AS city_total_revenue
    FROM city_month_rev
    GROUP BY city_name
),
ranked AS (
    SELECT
        city_name,
        month_id,
        revenue,
        RANK() OVER (PARTITION BY city_name ORDER BY revenue DESC) AS rnk
    FROM city_month_rev
)
SELECT
    r.city_name,
    dd.month_name AS highest_revenue_month,
    r.revenue,
    ROUND(r.revenue * 100.0 / NULLIF(t.city_total_revenue, 0), 2) AS pct_contribution
FROM ranked r
JOIN city_tot t ON r.city_name = t.city_name
JOIN trips_db.dim_date dd ON r.month_id = dd.start_of_month
WHERE r.rnk = 1
ORDER BY r.revenue DESC;
