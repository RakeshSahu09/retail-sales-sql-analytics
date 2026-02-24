ALTER TABLE fact_sales
ALTER COLUMN net_sales TYPE NUMERIC USING net_sales::NUMERIC;

-- Check the structure of both tables
SELECT column_name, data_type, is_nullable
FROM information_schema.columns
WHERE table_name = 'dim_store'
ORDER BY ordinal_position;

SELECT column_name, data_type, is_nullable
FROM information_schema.columns
WHERE table_name = 'fact_sales'
ORDER BY ordinal_position;