CREATE DATABASE IF NOT EXISTS sales_analytics;
USE sales_analytics;

CREATE TABLE IF NOT EXISTS sales_data (
    order_id INT,
    order_date DATE,
    ship_date DATE,
    customer_id VARCHAR(20),
    customer_name VARCHAR(100),
    segment VARCHAR(50),
    country VARCHAR(50),
    region VARCHAR(50),
    state VARCHAR(50),
    city VARCHAR(50),
    product_id VARCHAR(20),
    product_name VARCHAR(100),
    category VARCHAR(50),
    sub_category VARCHAR(50),
    sales DECIMAL(10,2),
    quantity INT,
    discount DECIMAL(4,2),
    profit DECIMAL(10,2)
);

DELIMITER $$

CREATE PROCEDURE generate_sales_data()
BEGIN
    DECLARE i INT DEFAULT 1;

    WHILE i <= 250 DO
        INSERT INTO sales_data VALUES (
            1000 + i,
            DATE_ADD('2023-01-01', INTERVAL FLOOR(RAND()*365) DAY),
            DATE_ADD('2023-01-05', INTERVAL FLOOR(RAND()*365) DAY),
            CONCAT('C', LPAD(i, 3, '0')),
            ELT(FLOOR(1 + RAND()*5), 'Amit', 'Neha', 'Rahul', 'Priya', 'David'),
            ELT(FLOOR(1 + RAND()*3), 'Consumer', 'Corporate', 'Home Office'),
            ELT(FLOOR(1 + RAND()*4), 'India', 'USA', 'UK', 'Germany'),
            ELT(FLOOR(1 + RAND()*4), 'South Asia', 'North America', 'Europe', 'Europe'),
            ELT(FLOOR(1 + RAND()*5), 'Karnataka', 'Maharashtra', 'California', 'Texas', 'Bavaria'),
            ELT(FLOOR(1 + RAND()*5), 'Bangalore', 'Mumbai', 'Los Angeles', 'Dallas', 'Munich'),
            CONCAT('P', LPAD(FLOOR(1 + RAND()*20), 3, '0')),
            ELT(FLOOR(1 + RAND()*6), 'Laptop', 'Chair', 'Printer', 'Desk', 'Mouse', 'Notebook'),
            ELT(FLOOR(1 + RAND()*3), 'Technology', 'Furniture', 'Office Supplies'),
            ELT(FLOOR(1 + RAND()*5), 'Accessories', 'Chairs', 'Storage', 'Paper', 'Machines'),
            ROUND(RAND()*80000 + 500, 2),
            FLOOR(RAND()*10 + 1),
            ROUND(RAND()*0.3, 2),
            ROUND(RAND()*20000 - 3000, 2)
        );
        SET i = i + 1;
    END WHILE;
END$$

DELIMITER ;