SELECT 
    gross_sales,
    discount_amount,
    tax_amount,
    net_sales,
    ROUND((gross_sales - discount_amount + tax_amount)::NUMERIC, 2) AS calculated_net_sales
FROM fact_sales
LIMIT 10;