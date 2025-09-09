
-- sample_data.sql
INSERT INTO dim_region VALUES
  (1,'East'),(2,'West'),(3,'North'),(4,'South');

INSERT INTO dim_customer VALUES
  (101,'Acme Corp','acme@example.com',1),
  (102,'Globex','globex@example.com',2),
  (103,'Initech','initech@example.com',3),
  (104,'Umbrella','umbrella@example.com',4);

INSERT INTO dim_product VALUES
  (201,'Widget A','Widgets'),
  (202,'Widget B','Widgets'),
  (203,'Gizmo C','Gizmos');

-- Minimal date rows
INSERT INTO dim_date VALUES
  (20250701,'2025-07-01',2025,3,7,'Jul',1,27),
  (20250702,'2025-07-02',2025,3,7,'Jul',2,27),
  (20250703,'2025-07-03',2025,3,7,'Jul',3,27),
  (20250704,'2025-07-04',2025,3,7,'Jul',4,27),
  (20250801,'2025-08-01',2025,3,8,'Aug',1,31),
  (20250802,'2025-08-02',2025,3,8,'Aug',2,31),
  (20250803,'2025-08-03',2025,3,8,'Aug',3,31);

INSERT INTO fact_sales VALUES
  (1,20250701,201,101,3,300.00),
  (2,20250701,202,102,5,550.00),
  (3,20250702,201,103,2,200.00),
  (4,20250703,203,101,1,150.00),
  (5,20250801,202,104,7,840.00),
  (6,20250802,201,101,4,400.00),
  (7,20250803,203,103,2,300.00);
