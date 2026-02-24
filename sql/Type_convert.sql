ALTER TABLE fact_sales
    ALTER COLUMN date TYPE DATE USING date::DATE,
    ALTER COLUMN quantity TYPE INTEGER USING quantity::INTEGER,
    ALTER COLUMN unit_price TYPE NUMERIC(10,2) USING unit_price::NUMERIC(10,2),
    ALTER COLUMN discount_pct TYPE NUMERIC(5,4) USING discount_pct::NUMERIC(5,4),
    ALTER COLUMN tax_pct TYPE NUMERIC(5,4) USING tax_pct::NUMERIC(5,4),
    ALTER COLUMN gross_sales TYPE NUMERIC(10,2) USING gross_sales::NUMERIC(10,2),
    ALTER COLUMN discount_amount TYPE NUMERIC(10,2) USING discount_amount::NUMERIC(10,2),
    ALTER COLUMN tax_amount TYPE NUMERIC(10,2) USING tax_amount::NUMERIC(10,2),
    ALTER COLUMN net_sales TYPE NUMERIC(10,2) USING net_sales::NUMERIC(10,2),
    ALTER COLUMN delivery_time_minutes TYPE INTEGER USING delivery_time_minutes::INTEGER,
    ALTER COLUMN rating TYPE NUMERIC(2,1) USING rating::NUMERIC(2,1);

ALTER TABLE dim_store
    ALTER COLUMN open_date TYPE DATE USING open_date::DATE,
    ALTER COLUMN area_sqft TYPE INTEGER USING area_sqft::INTEGER;

	