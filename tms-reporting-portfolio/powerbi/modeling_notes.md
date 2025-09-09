
# Power BI Modeling Notes
- Model: star schema (fact_sales with dim_date, dim_product, dim_customer, dim_region)
- Relationships: single direction from dimensions to fact
- Date table: use dim_date; mark as Date Table
- DAX focus: CALCULATE, ALL/ALLEXCEPT, USERELATIONSHIP (only if needed), DATEADD
- Performance: hide surrogate keys, reduce column cardinality, push heavy transforms upstream, use Performance Analyzer
- RLS: region-based role using a bridge (user-to-region mapping)
- Deployment: Dev/Test/Prod workspaces; certified datasets for shared models
