
-- Year-over-year revenue by month
WITH monthly AS (
  SELECT d.year, d.month, SUM(f.amount) AS revenue
  FROM fact_sales f
  JOIN dim_date d ON d.date_key = f.date_key
  GROUP BY 1,2
)
SELECT m.year, m.month, m.revenue,
       LAG(m.revenue, 12) OVER (ORDER BY m.year, m.month) AS revenue_prev_year,
       CASE WHEN LAG(m.revenue, 12) OVER (ORDER BY m.year, m.month) IS NULL 
            THEN NULL 
            ELSE (m.revenue - LAG(m.revenue, 12) OVER (ORDER BY m.year, m.month)) 
                 / LAG(m.revenue, 12) OVER (ORDER BY m.year, m.month) END AS yoy_pct
FROM monthly m
ORDER BY m.year, m.month;
