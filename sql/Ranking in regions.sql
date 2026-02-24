--Store Revenue Ranking Within Each Region


SELECT
    d.region,
    d.store_name,
    f.store_id,
    d.city,
    ROUND(SUM(f.net_sales), 2) AS total_revenue,
    RANK() OVER(PARTITION BY d.region ORDER BY SUM(f.net_sales) DESC) AS rank_within_region,
    ROUND(SUM(f.net_sales) * 100.0 / 
          SUM(SUM(f.net_sales)) OVER(PARTITION BY d.region), 2) AS pct_of_region_revenue
FROM fact_sales f
JOIN dim_store d ON f.store_id = d.store_id
WHERE f.order_status = 'Delivered'
AND f.date IS NOT NULL
GROUP BY d.region, d.store_name, f.store_id, d.city
ORDER BY d.region, rank_within_region;


/* East region's revenue is concentrated in Kolkata, with QuickCart Kolkata alone contributing ~6% 
of the entire region's revenue — while South and West show healthier distribution across stores */




--Cumulative Revenue %




WITH store_revenue AS (
    SELECT
        f.store_id,
        d.store_name,
        d.region,
        d.city,
        ROUND(SUM(f.net_sales), 2) AS total_revenue
    FROM fact_sales f
    JOIN dim_store d ON f.store_id = d.store_id
    WHERE f.order_status = 'Delivered'
    AND f.date IS NOT NULL
    GROUP BY f.store_id, d.store_name, d.region, d.city
),
ranked_stores AS (
    SELECT *,
        RANK() OVER(ORDER BY total_revenue DESC) AS revenue_rank,
        ROUND(total_revenue * 100.0 / SUM(total_revenue) OVER(), 2) AS pct_of_total,
        ROUND(SUM(total_revenue) OVER(ORDER BY total_revenue DESC) * 100.0 / 
              SUM(total_revenue) OVER(), 2) AS cumulative_pct
    FROM store_revenue
)
SELECT *
FROM ranked_stores
ORDER BY revenue_rank;