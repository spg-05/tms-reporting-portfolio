
-- 7-day rolling revenue (assuming daily grain present in dim_date)
WITH daily AS (
  SELECT d.date_value AS d, COALESCE(SUM(f.amount),0) AS revenue
  FROM dim_date d
  LEFT JOIN fact_sales f ON f.date_key = d.date_key
  GROUP BY 1
)
SELECT d,
       SUM(revenue) OVER (ORDER BY d ROWS BETWEEN 6 PRECEDING AND CURRENT ROW) AS revenue_7d
FROM daily
ORDER BY d;
