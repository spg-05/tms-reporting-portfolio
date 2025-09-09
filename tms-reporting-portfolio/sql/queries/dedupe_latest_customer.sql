
-- De-duplicate latest customer record by email (example pattern)
WITH ranked AS (
  SELECT c.*, 
         ROW_NUMBER() OVER (PARTITION BY email ORDER BY customer_key DESC) AS rn
  FROM dim_customer c
)
SELECT * FROM ranked WHERE rn = 1;
