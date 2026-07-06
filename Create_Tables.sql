-- CREATE TABLE cleaned_sales_data (
--     order_id INT PRIMARY KEY,
--     order_date DATE,
--     customer_name VARCHAR(100),
--     city VARCHAR(100),
--     product_name VARCHAR(200),
--     category VARCHAR(100),
--     price FLOAT,
--     quantity INT,
--     total_price FLOAT
-- );

-- CREATE TABLE watermark_table (
--     TableName VARCHAR(100),
--     WatermarkValue INT
-- );

-- INSERT INTO watermark_table (TableName, WatermarkValue)
-- VALUES ('cleaned_sales_data', -1);