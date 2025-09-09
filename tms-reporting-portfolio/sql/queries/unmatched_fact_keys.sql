
-- Find orphan keys in fact (data QA)
SELECT 'product_key' AS key_type, f.product_key
FROM fact_sales f
LEFT JOIN dim_product p ON p.product_key = f.product_key
WHERE p.product_key IS NULL
UNION ALL
SELECT 'customer_key', f.customer_key
FROM fact_sales f
LEFT JOIN dim_customer c ON c.customer_key = f.customer_key
WHERE c.customer_key IS NULL
UNION ALL
SELECT 'date_key', f.date_key
FROM fact_sales f
LEFT JOIN dim_date d ON d.date_key = f.date_key
WHERE d.date_key IS NULL;
