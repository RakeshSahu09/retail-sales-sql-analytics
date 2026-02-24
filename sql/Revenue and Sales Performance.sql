--Which month had the highest revenue
SELECT 
    TO_CHAR(date, 'MM') AS month,
    ROUND(SUM(net_sales), 2) AS total_revenue,
    COUNT(*) AS total_orders
FROM fact_sales
WHERE order_status = 'Delivered' and date is not null
GROUP BY TO_CHAR(date, 'MM')
ORDER BY month;

/* July, August and September show lower revenue not due to a business 
downturn, but due to lower data volume for those months — 
this should be flagged as a data limitation in any report. */


-- Year-wise Revenue Summary

SELECT
    TO_CHAR(date, 'YYYY') AS year,
    ROUND(SUM(net_sales), 2) AS total_revenue,
    COUNT(*) AS total_orders,
    ROUND(AVG(net_sales), 2) AS avg_order_value
FROM fact_sales
WHERE order_status = 'Delivered'
AND date IS NOT NULL
GROUP BY TO_CHAR(date, 'YYYY')
ORDER BY year ASC;


-- Top 10 Stores by Revenue

SELECT
    f.store_id,
    d.store_name,
    d.city,
    d.region,
    ROUND(SUM(f.net_sales), 2) AS total_revenue,
    COUNT(*) AS total_orders
FROM fact_sales f
JOIN dim_store d ON f.store_id = d.store_id
WHERE f.order_status = 'Delivered'
AND f.date IS NOT NULL
GROUP BY f.store_id, d.store_name, d.city, d.region
ORDER BY total_revenue DESC
LIMIT 10;


--Revenue by Region


SELECT
    d.region,
    ROUND(SUM(f.net_sales), 2) AS total_revenue,
    COUNT(*) AS total_orders,
    COUNT(DISTINCT f.store_id) AS number_of_stores,
    ROUND(SUM(f.net_sales) / COUNT(DISTINCT f.store_id), 2) AS revenue_per_store
FROM fact_sales f
JOIN dim_store d ON f.store_id = d.store_id
WHERE f.order_status = 'Delivered'
AND f.date IS NOT NULL
GROUP BY d.region
ORDER BY total_revenue DESC;


-- number of stores per region


SELECT region, COUNT(*) AS number_of_stores
FROM dim_store
GROUP BY region
ORDER BY number_of_stores DESC;

/* West region leads in total revenue not because individual stores are exceptional, 
but because it has the highest number of stores — revenue is distributed across many 
average-performing stores rather than a few star performers. */


--Regional Performance Scorecard

SELECT
    d.region,
    COUNT(DISTINCT f.store_id)              AS total_stores,
    ROUND(SUM(f.net_sales), 2)              AS total_revenue,
    ROUND(AVG(f.net_sales), 2)              AS avg_order_value,
    ROUND(SUM(f.net_sales) / 
          COUNT(DISTINCT f.store_id), 2)    AS revenue_per_store,
    COUNT(*)                                AS total_orders,
    ROUND(COUNT(*) * 100.0 / 
          SUM(COUNT(*)) OVER(), 2)          AS order_share_pct
FROM fact_sales f
JOIN dim_store d ON f.store_id = d.store_id
WHERE f.order_status = 'Delivered'
AND f.date IS NOT NULL
GROUP BY d.region
ORDER BY total_revenue DESC;


--store type performance

SELECT
    d.store_type,
    COUNT(DISTINCT f.store_id)          AS total_stores,
    ROUND(SUM(f.net_sales), 2)          AS total_revenue,
    ROUND(AVG(f.net_sales), 2)          AS avg_order_value,
    ROUND(AVG(f.delivery_time_minutes), 2) AS avg_delivery_time
FROM fact_sales f
JOIN dim_store d ON f.store_id = d.store_id
WHERE f.order_status = 'Delivered'
AND f.date IS NOT NULL
GROUP BY d.store_type
ORDER BY total_revenue DESC;



--Top 5 Cities by Revenue


SELECT
    d.city,
    d.region,
    COUNT(DISTINCT f.store_id)      AS total_stores,
    ROUND(SUM(f.net_sales), 2)      AS total_revenue,
    COUNT(*)                        AS total_orders
FROM fact_sales f
JOIN dim_store d ON f.store_id = d.store_id
WHERE f.order_status = 'Delivered'
AND f.date IS NOT NULL
GROUP BY d.city, d.region
ORDER BY total_revenue DESC
LIMIT 5;


