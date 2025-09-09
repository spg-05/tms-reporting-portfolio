
# Data Dictionary

## fact_sales
- sales_id (PK)
- date_key → dim_date.date_key
- product_key → dim_product.product_key
- customer_key → dim_customer.customer_key
- qty (INTEGER)
- amount (DECIMAL)

## dim_date
- date_key (yyyymmdd, PK)
- date_value (DATE)
- year, quarter, month, month_name, day, week

## dim_product
- product_key (PK)
- product_name (TEXT)
- category (TEXT)

## dim_customer
- customer_key (PK)
- customer_name (TEXT)
- email (TEXT)
- region_key → dim_region.region_key

## dim_region
- region_key (PK)
- region_name (TEXT)

## KPI Definitions
- Total Sales: SUM(fact_sales.amount)
- Active Customers: DISTINCTCOUNT(fact_sales.customer_key)
- YoY Sales %: (Current period sales - Prior year same period) / Prior year same period
- Top-N Products by Month: Rank products within each month by revenue
