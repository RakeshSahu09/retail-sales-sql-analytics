--Overall Operational Health Check

SELECT
    ROUND(AVG(delivery_time_minutes), 2)        AS avg_delivery_time,
    ROUND(MIN(delivery_time_minutes), 2)         AS fastest_delivery,
    ROUND(MAX(delivery_time_minutes), 2)         AS slowest_delivery,
    COUNT(CASE WHEN order_status = 'Cancelled' 
          THEN 1 END) * 100.0 / COUNT(*)         AS cancellation_rate,
    COUNT(CASE WHEN order_status = 'Returned' 
          THEN 1 END) * 100.0 / COUNT(*)         AS return_rate,
    ROUND(AVG(rating), 2)                        AS avg_rating
FROM fact_sales
WHERE date IS NOT NULL;


--Delivery Performance by Region


SELECT
    d.region,
    ROUND(AVG(f.delivery_time_minutes), 2)  AS avg_delivery_time,
    ROUND(MIN(f.delivery_time_minutes), 2)  AS fastest_delivery,
    ROUND(MAX(f.delivery_time_minutes), 2)  AS slowest_delivery,
    COUNT(CASE WHEN f.order_status = 'Cancelled' 
          THEN 1 END) * 100.0 / COUNT(*)    AS cancellation_rate,
    ROUND(AVG(f.rating), 2)                 AS avg_rating
FROM fact_sales f
JOIN dim_store d ON f.store_id = d.store_id
WHERE f.date IS NOT NULL
GROUP BY d.region
ORDER BY avg_delivery_time ASC;



--Cancellation Rate by Payment Mode


SELECT
    payment_mode,
    COUNT(*)                                        AS total_orders,
    COUNT(CASE WHEN order_status = 'Cancelled' 
          THEN 1 END)                               AS cancelled_orders,
    ROUND(COUNT(CASE WHEN order_status = 'Cancelled' 
          THEN 1 END) * 100.0 / COUNT(*), 2)        AS cancellation_rate,
    ROUND(AVG(rating), 2)                           AS avg_rating
FROM fact_sales
WHERE date IS NOT NULL
GROUP BY payment_mode
ORDER BY cancellation_rate DESC;


-- UPDATE fact_sales
-- SET payment_mode = TRIM(BOTH '_' FROM LOWER(payment_mode));


-- SELECT DISTINCT payment_mode, COUNT(*) AS total_orders
-- FROM fact_sales
-- GROUP BY payment_mode
-- ORDER BY payment_mode;

/* Regional operational metrics show near-identical 
 values across all regions — a characteristic of synthetic
 data generation. In real-world analysis, significant regional 
 variance would be expected and investigated. */