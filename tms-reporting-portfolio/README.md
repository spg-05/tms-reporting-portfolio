# TMS Reporting Portfolio (SQL + Power BI) — Pallavi Suram

**Role target:** Reporting Analyst (3 years' experience)  
**Focus:** Sales reporting pack on a **star schema**, SQL data QA, and Power BI modeling/DAX.

## Star Schema
**Fact:** `fact_sales` (date_key, product_key, customer_key, qty, amount)  
**Dims:** `dim_date`, `dim_product`, `dim_customer`, `dim_region`

![ERD](docs/erd_star_schema.png)

## KPIs & Measures
- Total Sales, YoY Sales %, Active Customers, Top-N Products by Month
- Refresh cadence: daily; **Row-Level Security** by region (notes in `powerbi/modeling_notes.md`)

## Repo Structure
```
tms-reporting-portfolio/
├─ sql/
│  ├─ schema.sql
│  ├─ sample_data.sql
│  └─ queries/
│     ├─ top_products_by_month.sql
│     ├─ rolling_7d_revenue.sql
│     ├─ dedupe_latest_customer.sql
│     ├─ unmatched_fact_keys.sql
│     └─ revenue_yoy.sql
├─ powerbi/
│  ├─ measures_dax.txt
│  └─ modeling_notes.md
└─ docs/
   ├─ erd_star_schema.png
   └─ data_dictionary.md
```

## How to run locally (DuckDB or SQLite)
- **DuckDB (recommended):**
  ```sql
  -- In duckdb CLI
  .read sql/schema.sql
  .read sql/sample_data.sql
  .read sql/queries/top_products_by_month.sql
  ```
- **SQLite (fallback):** remove `GENERATED ALWAYS` and date functions as needed.

## Talking Points (interview)
- Star schema rationale (simple DAX, fast models, consistent KPIs)
- SQL patterns: window functions, de-dupe, data QA (unmatched keys), rolling metrics
- Power BI: single-direction relationships, Date table, core DAX (`CALCULATE`, `ALL`, `DATEADD`), performance checks
- Ops: quarter-end checklist, refresh SLAs, RLS by region

*Last updated:* 2025-09-09
