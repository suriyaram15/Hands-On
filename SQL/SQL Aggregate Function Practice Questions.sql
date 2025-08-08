
CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    cust_name VARCHAR(50),
    region VARCHAR(20),
    amount DECIMAL(10 , 2 ),
    sale_date DATE
);

INSERT INTO sales (sale_id, cust_name, region, amount, sale_date) VALUES
(1, 'Suriya', 'Chennai', 12500.50, '2025-08-01'),
(2, 'Ram', 'Madurai', 8500.00, '2025-08-02'),
(3, 'Ganesh', 'Coimbatore', 14200.75, '2025-08-03'),
(4, 'Chibi', 'Trichy', 6200.00, '2025-08-04'),
(5, 'Kabi', 'Salem', 9800.25, '2025-08-05'),
(6, 'Priya', 'Erode', 15000.00, '2025-08-06'),
(7, 'Kamala', 'Tirunelveli', 7400.50, '2025-08-07'),
(8, 'Gowtham', 'Thanjavur', 9100.00, '2025-08-07'),
(9, 'Arun', 'Vellore', 11250.00, '2025-08-06'),
(10, 'Vicky', 'Kanchipuram', 13400.80, '2025-08-05'),
(11, 'Suriya', 'Chennai', 1250.50, '2025-08-01'),
(12, 'Ram', 'Madurai', 8500.00, '2025-08-02'),
(13, 'Suriya', 'Coimbatore', 134200.75, '2025-08-03'),
(14, 'Ram', 'Madurai', 36200.00, '2025-08-04'),
(15, 'Ram', 'Chennai', 93800.25, '2025-08-05'),
(16, 'Suriya', 'Coimbatore', 1500.00, '2025-08-06'),
(17, 'Ram', 'Chennai', 740.50, '2025-08-07');

Select SUM(amount) as total_amt from sales;

select AVG(amount) as avg_amt from sales;

select MAX(amount) as max_amt from sales;

select COUNT(*) from sales;

select cust_name, COUNT(*) from sales group by cust_name;

select region, AVG(amount) from sales group by region;

select region, count(*) from sales group by region;

select sale_date, count(*) from sales group by sale_date;

select cust_name, sum(amount) as total_amt from sales group by cust_name order by total_amt desc ;

SELECT region, COUNT(*) AS sales_count
FROM sales
GROUP BY region
ORDER BY sales_count DESC;

SELECT cust_name, SUM(amount) AS total_amt
FROM sales
GROUP BY cust_name
ORDER BY total_amt DESC
LIMIT 3;


SELECT sale_date, SUM(amount) AS total_amt
FROM sales
GROUP BY sale_date
ORDER BY total_amt DESC;

SELECT cust_name, COUNT(*) AS sales_count
FROM sales
GROUP BY cust_name
HAVING COUNT(*) > 1;

SELECT cust_name, SUM(amount) AS total_amt
FROM sales
GROUP BY cust_name
HAVING SUM(amount) > 2000;

SELECT region, AVG(amount) AS avg_amt
FROM sales
GROUP BY region
HAVING AVG(amount) > 1000;

SELECT sale_date, SUM(amount) AS total_amt
FROM sales
GROUP BY sale_date
HAVING SUM(amount) > 3000;


SELECT cust_name, COUNT(*) AS sales_count
FROM sales
GROUP BY cust_name
HAVING COUNT(*) >= 3;

SELECT region, COUNT(*) AS sales_count
FROM sales
GROUP BY region
HAVING COUNT(*) > 5;
