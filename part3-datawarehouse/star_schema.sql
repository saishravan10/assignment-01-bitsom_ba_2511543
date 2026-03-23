-- Dimension Tables
create table dim_date (
    date_id INT PRIMARY KEY,
    full_date DATE NOT NULL,
    year INT NOT NULL,
    month INT NOT NULL,
    day INT NOT NULL
);

create table dim_store (
    store_id INT PRIMARY KEY,
    store_name VARCHAR(100),
    store_city VARCHAR(100)
);

create table dim_product (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50)
);

-- Fact Table
create table fact_sales (
    sales_id INT PRIMARY KEY,
    date_id INT,
    store_id INT,
    product_id INT,
    units_sold INT,
    unit_price DECIMAL(10,2),
    revenue DECIMAL(10,2),
    FOREIGN KEY (date_id) REFERENCES dim_date(date_id),
    FOREIGN KEY (store_id) REFERENCES dim_store(store_id),
    FOREIGN KEY (product_id) REFERENCES dim_product(product_id)
);

-- Sample Cleaned Inserts
insert into dim_date values
(20240101,'2024-01-01',2024,1,1),
(20240201,'2024-02-01',2024,2,1),
(20240301,'2024-03-01',2024,3,1);

insert into dim_store values
(1,'Chennai Anna','Chennai'),
(2,'Mumbai Central','Mumbai'),
(3,'Pune FC Road','Pune');

insert into dim_product values
(101,'Smartwatch','Electronics'),
(102,'Jeans','Clothing'),
(103,'Atta 10kg','Groceries');

insert into fact_sales values
(1,20240101,1,101,3,58851.01,176553.03),
(2,20240101,2,102,16,2317.47,37079.52),
(3,20240201,3,103,12,52464.00,629568.00),
(4,20240301,1,103,9,52464.00,472176.00),
(5,20240201,2,101,2,58851.01,117702.02),
(6,20240301,3,102,5,2317.47,11587.35),
(7,20240101,1,103,4,52464.00,209856.00),
(8,20240301,2,101,1,58851.01,58851.01),
(9,20240201,3,102,8,2317.47,18539.76),
(10,20240301,1,101,4,58851.01,235404.04);
