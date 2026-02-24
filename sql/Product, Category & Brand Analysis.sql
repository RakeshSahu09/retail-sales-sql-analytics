--Category Performance Scorecard


SELECT
    category,
    COUNT(*)                                AS total_orders,
    ROUND(SUM(net_sales), 2)               AS total_revenue,
    ROUND(AVG(net_sales), 2)               AS avg_order_value,
    ROUND(AVG(discount_pct) * 100, 2)      AS avg_discount_pct,
    ROUND(AVG(rating), 2)                  AS avg_rating,
    COUNT(CASE WHEN order_status = 'Cancelled' 
          THEN 1 END) * 100.0 / COUNT(*) AS cancellation_rate
FROM fact_sales
WHERE date IS NOT NULL
GROUP BY category
ORDER BY total_revenue DESC;

-- Brand Leaderboard (Top 10)

SELECT
    brand,
    category,
    COUNT(*)                            AS total_orders,
    ROUND(SUM(net_sales), 2)           AS total_revenue,
    ROUND(AVG(net_sales), 2)           AS avg_order_value,
    ROUND(AVG(discount_pct) * 100, 2)  AS avg_discount_pct
FROM fact_sales
WHERE order_status = 'Delivered'
AND date IS NOT NULL
GROUP BY brand, category
ORDER BY total_revenue DESC
LIMIT 10;


--Discount Impact Analysis

SELECT
    category,
    ROUND(AVG(discount_pct) * 100, 2)      AS avg_discount_pct,
    ROUND(SUM(gross_sales), 2)             AS gross_revenue,
    ROUND(SUM(discount_amount), 2)         AS total_discount_given,
    ROUND(SUM(net_sales), 2)               AS net_revenue,
    ROUND(SUM(discount_amount) * 100.0 / 
          SUM(gross_sales), 2)             AS discount_to_sales_ratio
FROM fact_sales
WHERE order_status = 'Delivered'
AND date IS NOT NULL
GROUP BY category
ORDER BY discount_to_sales_ratio DESC;

/* Fruits & Vegetables ranks 3rd in revenue but carries the 
highest discount burden — meaning its revenue is the least efficiently 
earned. Grocery leads in both volume and relatively lower discounting, 
making it the strongest category overall. */