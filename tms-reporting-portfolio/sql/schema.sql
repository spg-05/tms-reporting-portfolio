
-- schema.sql
PRAGMA enable_verification;

CREATE TABLE dim_date(
  date_key INTEGER PRIMARY KEY, -- yyyymmdd
  date_value DATE,
  year INTEGER,
  quarter INTEGER,
  month INTEGER,
  month_name TEXT,
  day INTEGER,
  week INTEGER
);

CREATE TABLE dim_product(
  product_key INTEGER PRIMARY KEY,
  product_name TEXT NOT NULL,
  category TEXT
);

CREATE TABLE dim_customer(
  customer_key INTEGER PRIMARY KEY,
  customer_name TEXT NOT NULL,
  email TEXT,
  region_key INTEGER
);

CREATE TABLE dim_region(
  region_key INTEGER PRIMARY KEY,
  region_name TEXT
);

CREATE TABLE fact_sales(
  sales_id INTEGER PRIMARY KEY,
  date_key INTEGER REFERENCES dim_date(date_key),
  product_key INTEGER REFERENCES dim_product(product_key),
  customer_key INTEGER REFERENCES dim_customer(customer_key),
  qty INTEGER,
  amount DECIMAL(12,2)
);
