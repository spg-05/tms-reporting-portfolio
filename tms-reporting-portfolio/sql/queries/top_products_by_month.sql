
-- Top-N products by revenue per month
WITH rev AS (
  SELECT d.year, d.month, p.product_name,
         SUM(f.amount) AS revenue
  FROM fact_sales f
  JOIN dim_date d ON d.date_key = f.date_key
  JOIN dim_product p ON p.product_key = f.product_key
  GROUP BY 1,2,3
),
ranked AS (
  SELECT *, DENSE_RANK() OVER (PARTITION BY year, month ORDER BY revenue DESC) rnk
  FROM rev
)
SELECT * FROM ranked WHERE rnk <= 3 ORDER BY year, month, rnk;
