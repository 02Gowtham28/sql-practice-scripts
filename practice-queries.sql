USE EXAMPLE;
GO

SELECT name FROM sys.tables;

-- Creating employees table and inserting data

CREATE TABLE employees (
emp_id INT PRIMARY KEY,
emp_name VARCHAR(40),
dept_id INT,
job_title VARCHAR(30),
salary DECIMAL(10,2)
);

INSERT INTO employees (emp_id, emp_name, dept_id, job_title, salary) VALUES
(1, 'Amit', 1, 'Manager', 75000),
(2, 'Neha', 2, 'Salesman', 48000),
(3, 'Ravi', 3, 'Analyst', 52000),
(4, 'Simran', 4, 'Clerk', 31000),
(5, 'Deepak', 1, 'Manager', 78000),
(6, 'Priya', 2, 'Salesman', 49500),
(7, 'Karan', 3, 'Analyst', 53000),
(8, 'Maya', 4, 'Clerk', 32000),
(9, 'Rahul', 1, 'Manager', 76000),
(10, 'Sonia', 2, 'Salesman', 47000),
(11, 'Gaurav', 3, 'Analyst', 51500),
(12, 'Rekha', 4, 'Clerk', 30500),
(13, 'Tina', 1, 'Manager', 74000),
(14, 'Varun', 2, 'Salesman', 48500),
(15, 'Isha', 3, 'Analyst', 52500),
(16, 'Nitin', 4, 'Clerk', 30000),
(17, 'Renu', 1, 'Manager', 77000),
(18, 'Ajay', 2, 'Salesman', 49000),
(19, 'Sunil', 3, 'Analyst', 53500),
(20, 'Alka', 4, 'Clerk', 31500),
(21, 'Manish', 1, 'Manager', 80000),
(22, 'Nisha', 2, 'Salesman', 48300);


-- Creating departments table and inserting data

CREATE TABLE departments (
dept_id INT PRIMARY KEY,
dept_name VARCHAR(40),
location VARCHAR(40)
);

INSERT INTO departments (dept_id, dept_name, location) VALUES
(1, 'Management', 'Delhi'),
(2, 'Sales', 'Mumbai'),
(3, 'Analysis', 'Bangalore'),
(4, 'Clerical', 'Chennai'),
(5, 'Support', 'Hyderabad'),
(6, 'HR', 'Pune'),
(7, 'Development', 'Noida'),
(8, 'Design', 'Kolkata'),
(9, 'Marketing', 'Jaipur'),
(10, 'Finance', 'Ahmedabad'),
(11, 'Procurement', 'Surat'),
(12, 'Logistics', 'Nagpur'),
(13, 'Admin', 'Lucknow'),
(14, 'Legal', 'Coimbatore'),
(15, 'Consulting', 'Bhopal'),
(16, 'Customer Care', 'Kanpur'),
(17, 'Testing', 'Patna'),
(18, 'QA', 'Vadodara'),
(19, 'Research', 'Agra'),
(20, 'Operations', 'Rajkot'),
(21, 'Security', 'Gwalior');


-- Creating products table and inserting data

CREATE TABLE products (
prod_id INT PRIMARY KEY,
prod_name VARCHAR(40),
category VARCHAR(30),
price DECIMAL(8,2)
);

INSERT INTO products (prod_id, prod_name, category, price) VALUES
(1, 'Laptop-A', 'Electronics', 61000),
(2, 'Tablet-B', 'Electronics', 18500),
(3, 'Chair-C', 'Furniture', 3200),
(4, 'Desk-D', 'Furniture', 9200),
(5, 'Mouse-E', 'Electronics', 900),
(6, 'Shirt-F', 'Apparel', 800),
(7, 'Jeans-G', 'Apparel', 1200),
(8, 'Water Bottle-H', 'Accessories', 450),
(9, 'Speaker-I', 'Electronics', 2500),
(10, 'Lamp-J', 'Furniture', 1150),
(11, 'Backpack-K', 'Accessories', 1900),
(12, 'Smartphone-L', 'Electronics', 34000),
(13, 'Pen-M', 'Stationery', 50),
(14, 'Notebook-N', 'Stationery', 110),
(15, 'Sofa-O', 'Furniture', 22500),
(16, 'Shoes-P', 'Apparel', 2100),
(17, 'Fan-Q', 'Electronics', 3700),
(18, 'Hat-R', 'Apparel', 650),
(19, 'Dress-S', 'Apparel', 2700),
(20, 'Monitor-T', 'Electronics', 15100),
(21, 'Gloves-U', 'Accessories', 350);


-- Creating sales table and inserting data

CREATE TABLE sales (
sale_id INT PRIMARY KEY,
emp_id INT,
prod_id INT,
customer_id INT,
sale_amount DECIMAL(10,2),
sale_date DATE
);

INSERT INTO sales (sale_id, emp_id, prod_id, customer_id, sale_amount, sale_date) VALUES
(1, 2, 3, 5, 3200, '2025-01-01'),
(2, 2, 5, 3, 900, '2025-01-03'),
(3, 6, 1, 12, 61000, '2025-01-06'),
(4, 18, 4, 1, 9200, '2025-01-08'),
(5, 14, 6, 8, 800, '2025-01-10'),
(6, 2, 19, 9, 2700, '2025-01-12'),
(7, 10, 12, 15, 34000, '2025-01-15'),
(8, 14, 17, 14, 3700, '2025-01-18'),
(9, 22, 20, 2, 15100, '2025-01-20'),
(10, 6, 7, 11, 1200, '2025-01-22'),
(11, 18, 9, 18, 2500, '2025-01-23'),
(12, 14, 8, 6, 450, '2025-01-25'),
(13, 18, 11, 7, 1900, '2025-01-28'),
(14, 10, 16, 19, 2100, '2025-01-30'),
(15, 6, 13, 13, 50, '2025-02-01'),
(16, 14, 14, 10, 110, '2025-02-05'),
(17, 2, 15, 21, 22500, '2025-02-08'),
(18, 22, 2, 17, 18500, '2025-02-10'),
(19, 6, 18, 20, 650, '2025-02-12'),
(20, 18, 10, 4, 1150, '2025-02-13'),
(21, 10, 21, 16, 350, '2025-02-14');


-- Creating customers table and inserting data

CREATE TABLE customers (
customer_id INT PRIMARY KEY,
customer_name VARCHAR(50),
region_id INT
);

INSERT INTO customers (customer_id, customer_name, region_id) VALUES
(1, 'Shubham', 1),
(2, 'Shalini', 2),
(3, 'Arjun', 3),
(4, 'Ritika', 4),
(5, 'Vikas', 5),
(6, 'Harsh', 1),
(7, 'Ayesha', 2),
(8, 'Supriya', 3),
(9, 'Rahul', 4),
(10, 'Kiara', 5),
(11, 'Ashish', 1),
(12, 'Rohit', 2),
(13, 'Sneha', 3),
(14, 'Prateek', 4),
(15, 'Abhishek', 5),
(16, 'Siddharth', 1),
(17, 'Ananya', 2),
(18, 'Mayank', 3),
(19, 'Ankur', 4),
(20, 'Yash', 5),
(21, 'Gayatri', 1);


-- Creating regions table and inserting data

CREATE TABLE regions (
region_id INT PRIMARY KEY,
region_name VARCHAR(30)
);

INSERT INTO regions (region_id, region_name) VALUES
(1, 'North'),
(2, 'South'),
(3, 'East'),
(4, 'West'),
(5, 'Central'),
(6, 'Northeast'),
(7, 'Southwest'),
(8, 'Southeast'),
(9, 'Northwest'),
(10, 'Midwest'),
(11, 'Far East'),
(12, 'Far West'),
(13, 'Upper North'),
(14, 'Lower South'),
(15, 'Upper East'),
(16, 'Lower West'),
(17, 'Heartland'),
(18, 'Territory 18'),
(19, 'Territory 19'),
(20, 'Territory 20'),
(21, 'Territory 21');


-- Queries
 
SELECT * FROM employees;
SELECT * FROM departments;
SELECT * FROM products;
SELECT * FROM sales;
SELECT * FROM customers;
SELECT * FROM regions;



-- **************************  ( EASY QUERIES ) ******************************

-- List all employees and their salaries.
SELECT emp_id, emp_name,salary
FROM employees;

-- Which products cost more than 5000?
SELECT prod_name, price as cost 
FROM products
WHERE price > 50000;

-- Show all customer names sorted alphabetically.
SELECT customer_name 
FROM customers
ORDER BY customer_name;

-- Find all departments located in 'Mumbai'.
SELECT dept_id, dept_name
FROM departments
WHERE location = 'Mumbai';

-- List employees with the job title 'Analyst'.
SELECT emp_id, emp_name, job_title
FROM employees
WHERE job_title = 'Analyst';

-- Show employees who have a salary above 50000.
SELECT emp_id, emp_name, job_title, salary
FROM employees
WHERE salary > 50000;

-- Which products are in the 'Furniture' category?
SELECT prod_id, prod_name, category
FROM products
WHERE category = 'Furniture';

-- Find regions whose name starts with 'North'.
SELECT region_name
FROM regions
WHERE region_name LIKE 'North%';

-- List all sales made on '2025-02-01'.
SELECT * 
FROM sales
WHERE CAST(sale_date AS DATE) = '2025-02-01';

-- How many employees are there in the 'Clerical' department?
SELECT COUNT(*) AS Total_Clerical_department_employees
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
WHERE d.dept_name = 'Clerical';

-- Find all customers from region 'West'.
SELECT *
FROM customers c 
JOIN regions r ON c.region_id = r.region_id
WHERE r.region_name = 'West';

-- List sales where the sale amount is less than 2000.
SELECT *
FROM sales 
WHERE sale_amount < 2000;

-- Show the price of 'Smartphone-L'.
SELECT prod_name, price
FROM products
WHERE prod_name = 'Smartphone-L';

-- List the job titles available among employees.
SELECT DISTINCT job_title
FROM employees;

-- Show today's date (use SQL current date function).
SELECT GETDATE() AS Todays_Date;
SELECT CAST(GETDATE() AS DATE) AS Todays_Date;

-- Find the number of products in the 'Electronics' category.
SELECT COUNT(*) AS Total_electronics_products
FROM products
WHERE category = 'Electronics';



-- *************************   ( MEDIUM QUERIES )   **************************

-- Show all employees along with their department name.
SELECT e.emp_id, e.emp_name, d.dept_name
FROM employees e
JOIN departments d 
ON e.dept_id = d.dept_id;

-- Which product had the highest price?
SELECT prod_name, price
FROM products
WHERE price = 
(SELECT MAX(price)
FROM products);
-- or
WITH Ranked_Products AS(
SELECT prod_name, price,
RANK() OVER(ORDER BY price DESC) AS Rank_Level
FROM products
)
SELECT prod_name, price
FROM Ranked_Products
WHERE Rank_Level = 1;

-- List total sales amount for each employee.
SELECT e.emp_id, e.emp_name, SUM(s.sale_amount) AS Total_sales
FROM employees e 
JOIN sales s ON e.emp_id = s.emp_id
GROUP BY e.emp_id, e.emp_name;

-- Which customers have never made a purchase (are not in sales table)?
SELECT c.customer_id, c.customer_name
FROM customers c
LEFT JOIN sales s ON c.customer_id = s.customer_id
WHERE s.customer_id IS NULL;
--or
SELECT customer_id, customer_name
FROM customers
WHERE customer_ID NOT IN (
SELECT customer_id FROM sales);

-- List the products that have never been sold.
SELECT p.prod_id, p.prod_name
FROM products p
LEFT JOIN sales s ON p.prod_id = s.prod_id
WHERE s.prod_id IS NULL;
--or
SELECT prod_id, prod_name
FROM products
WHERE prod_id NOT IN ( 
SELECT prod_id FROM sales);

-- For each department, show the average salary of its employees.
SELECT d.dept_name, AVG(e.salary) AS Average_Salary
FROM departments d 
JOIN employees e ON d.dept_id = e.dept_id
GROUP BY d.dept_name
ORDER BY d.dept_name;

-- Which region has the most customers?
WITH customer_count AS(
SELECT r.region_name, COUNT(*) AS Number_of_customers
FROM regions r 
JOIN customers c ON r.region_id = c.region_id
GROUP BY r.region_name
)
SELECT region_name, Number_of_customers
FROM customer_count
WHERE Number_of_customers = (SELECT MAX(Number_of_customers) FROM customer_count);
--OR
WITH CTE AS (
SELECT r.region_name, COUNT(*) AS Number_of_customers, 
RANK() OVER(ORDER BY COUNT(*) DESC) AS Levels
FROM regions r 
JOIN customers c ON r.region_id = c.region_id
GROUP BY r.region_name
)
SELECT region_name, Number_of_customers
FROM CTE
WHERE Levels = 1; 

-- Show each employee's name, department, and manager (assuming managers are also employees in the same table).
WITH manager AS(
SELECT m.emp_id AS manager_id, m.emp_name AS manager
FROM employees m
)
SELECT e.emp_name, d.dept_name,m.manager
FROM employees e 
JOIN departments d ON e.dept_id = d.dept_id
LEFT JOIN manager m ON e.emp_id = m.manager_id;

-- Show top 3 employees with highest average sale amount.
WITH highest_average_salary AS (
SELECT emp_name,AVG(salary) AS average_salary,
ROW_NUMBER() OVER(ORDER BY AVG(salary) DESC) AS average_salary_rank
FROM employees
GROUP BY emp_name
)
SELECT emp_name, average_salary
FROM highest_average_salary
WHERE average_salary_rank <=3;

-- Which two departments have the closest average employee salary?
WITH dept_avg_salary AS(
SELECT d.dept_name, AVG(e.salary) as avg_dept_salary
FROM departments d 
JOIN employees e ON d.dept_id = e.dept_id
GROUP BY d.dept_name
),
average_salary AS(
SELECT AVG(salary) avg_salary
FROM employees
),
final AS(
SELECT dept_name,
ABS(avg_salary - avg_dept_salary) AS differ,
ROW_NUMBER() OVER(ORDER BY ABS(avg_salary - avg_dept_salary)) AS difference_rank
FROM dept_avg_salary
CROSS JOIN average_salary
)
SELECT dept_name
FROM final
WHERE difference_rank <=2;

-- Which customers purchased both products from 'Electronics' and 'Apparel' categories?
SELECT c.customer_name
FROM customers c
JOIN sales s ON c.customer_id = s.customer_id
JOIN products p ON s.prod_id = p.prod_id
WHERE p.category IN ('Electronics', 'Apparel')
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(DISTINCT p.category) = 2;

-- What is the total sales amount in each region?
SELECT r.region_name, SUM(s.sale_amount) AS total_sales
FROM regions r
JOIN customers c ON r.region_id = c.region_id
JOIN sales s ON c.customer_id = s.customer_id
GROUP BY r.region_name
ORDER BY  total_sales DESC;

-- List the employees who sold the largest number of products.
WITH product_count AS(
SELECT e.emp_name, COUNT(*) AS n_of_product_sold
FROM employees e
JOIN sales s ON e.emp_id = s.emp_id
JOIN products p ON s.prod_id = p.prod_id 
GROUP BY e.emp_name
),
max_count AS(
SELECT MAX(n_of_product_sold) AS highest_count
FROM product_count
)
SELECT p.emp_name
FROM product_count p
JOIN max_count m ON p.n_of_product_sold = m.highest_count;

-- Find the employee(s) who have handled sales for the highest number of unique customers.
WITH customer_count AS(
SELECT e.emp_name, COUNT(DISTINCT(c.customer_name)) AS n_of_customer
FROM employees e
JOIN sales s ON e.emp_id = s.emp_id
JOIN customers c ON s.customer_id = c.customer_id
GROUP BY e.emp_name
),
highest_count AS(
SELECT MAX(n_of_customer) AS highest_customer_count
FROM customer_count
)
SELECT u.emp_name
FROM customer_count u
JOIN highest_count h ON u.n_of_customer = h.highest_customer_count;

-- Show the list of products sold in February 2025.
SELECT p.prod_id, p.prod_name, s.sale_date
FROM products p 
JOIN sales s ON p.prod_id = s.prod_id
WHERE MONTH(s.sale_date) = '2' AND YEAR(s.sale_date) = '2025';

-- For each job title, show the minimum and maximum salary.
SELECT job_title, MIN(salary) as minimum_salary, MAX(salary) AS maximum_salary
FROM employees
GROUP BY job_title;

-- List customers whose name contains two or more vowels in a row.
SELECT customer_name
FROM customers
WHERE customer_name LIKE '%aa%'
OR customer_name LIKE '%ae%'
OR customer_name LIKE '%ai%'
OR customer_name LIKE '%ao%'
OR customer_name LIKE '%au%'
OR customer_name LIKE '%ea%'
OR customer_name LIKE '%ee%'
OR customer_name LIKE '%ei%'
OR customer_name LIKE '%eo%'
OR customer_name LIKE '%eu%'
OR customer_name LIKE '%ia%'
OR customer_name LIKE '%ie%'
OR customer_name LIKE '%ii%'
OR customer_name LIKE '%io%'
OR customer_name LIKE '%iu%'
OR customer_name LIKE '%oa%'
OR customer_name LIKE '%oe%'
OR customer_name LIKE '%oi%'
OR customer_name LIKE '%oo%'
OR customer_name LIKE '%ou%'
OR customer_name LIKE '%ua%'
OR customer_name LIKE '%ue%'
OR customer_name LIKE '%ui%'
OR customer_name LIKE '%uo%'
OR customer_name LIKE '%uu%';

-- Which two products have the smallest price difference?
SELECT TOP 2 prod_name, price, LEAD(price) OVER(ORDER BY price) AS next_price,
LEAD(price) OVER(ORDER BY price) - price AS price_difference
FROM products
ORDER BY price_difference;
-- OR
WITH price_diff AS(
SELECT prod_name,price, LEAD(price) OVER(ORDER BY price) AS next_price,
LEAD(price) OVER(ORDER BY price) - price AS price_difference
FROM products
),
top2_product AS(
SELECT prod_name, price, next_price, price_difference,
RANK() OVER(ORDER BY price_difference) AS price_diff_rank
FROM price_diff
)
SELECT prod_name, price, next_price, price_difference
FROM top2_product
WHERE price_diff_rank <=2;

-- Find the sale with the second highest sale amount.
WITH sale AS(
SELECT * FROM sales),
second_highest_sale AS(
SELECT *,
ROW_NUMBER() OVER(ORDER BY sale_amount DESC) AS sale_level
FROM sale
)
SELECT * FROM sale s
JOIN second_highest_sale h ON h.sale_id = s.sale_id
WHERE h.sale_level = 2;


-- ****************************  ( HARD QUERIES )  ***************************

-- Show the employee(s) whose salary is above the average salary for their department, and who also made more than 5 sales.
WITH emp_salary AS(
SELECT e.emp_id, e.emp_name, d.dept_id, d.dept_name, salary
FROM employees e 
JOIN departments d ON e.dept_id = d.dept_id
),
avg_salary AS(
SELECT e.dept_id, d.dept_name, AVG(e.salary) AS avg_salary
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
GROUP BY e.dept_id, d.dept_name
),
sales_count AS(
SELECT emp_id, COUNT(*) AS sale_count
FROM sales
GROUP BY emp_id
)
SELECT es.emp_name, es.dept_name, es.salary, a.avg_salary
FROM emp_salary es
JOIN avg_salary a ON es.dept_id = a.dept_id AND es.salary > a.avg_salary
JOIN sales_count s ON es.emp_id = s.emp_id
WHERE s.sale_count > 5;

-- For each department, list the employee who made the single highest-value sale for that department.
WITH dept_emp_saleamount AS(
SELECT e.emp_name, d.dept_name, s.sale_amount,
ROW_NUMBER() OVER(PARTITION BY d.dept_name ORDER BY s.sale_amount DESC) AS sale_amount_level
FROM employees e 
JOIN departments d ON e.dept_id = d.dept_id
JOIN sales s ON e.emp_id = s.emp_id
)
SELECT emp_name, dept_name, sale_amount
FROM dept_emp_saleamount
WHERE sale_amount_level = 1;

-- Find all sales where the product's category is different from every other product the customer previously purchased.
SELECT s.sale_id, s.sale_date, c.customer_name, p.prod_name, p.category
FROM sales s
JOIN products p ON s.prod_id = p.prod_id
JOIN customers c ON s.customer_id = c.customer_id
WHERE NOT EXISTS (
SELECT 1
FROM sales s_prev
JOIN products p_prev ON s_prev.prod_id = p_prev.prod_id
WHERE s_prev.customer_id = s.customer_id
AND s_prev.sale_date < s.sale_date
AND p_prev.category = p.category
);

-- List all employees who have never made a sale but work in a department where the average salary is above 60000.
WITH average_salary AS(
SELECT dept_id
FROM employees
GROUP BY dept_id
HAVING AVG(salary) >60000
),
no_sale_made AS(
SELECT e.emp_id, e.emp_name, e.dept_id
FROM employees e
JOIN sales s ON e.emp_id = s.emp_id
WHERE s.emp_id IS NULL
)
SELECT n.emp_name
FROM no_sale_made n
JOIN average_salary a ON n.dept_id = a.dept_id;

-- For each region, show the top-selling product category based on total sales amount.
WITH CTE AS(
SELECT r.region_name, p.category, SUM(s.sale_amount) AS total_sale_amount,
RANK() OVER(PARTITION BY r.region_name ORDER BY SUM(s.sale_amount) DESC) AS total_sale_rank
FROM products p
JOIN sales s ON p.prod_id = s.prod_id
JOIN customers c ON s.customer_id = c.customer_id
JOIN regions r ON c.region_id = r.region_id
GROUP BY r.region_name, p.category
)
SELECT region_name, category
FROM CTE
WHERE total_sale_rank = 1;

-- Find customers who bought the same product more than once.
SELECT DISTINCT c.customer_name
FROM customers c
JOIN sales s ON c.customer_id = s.customer_id
GROUP BY c.customer_name, s.prod_id
HAVING COUNT(*) > 1;

-- List departments that have no employees with the job title 'Analyst' or 'Manager'.
SELECT d.dept_name
FROM departments d
WHERE NOT EXISTS (
SELECT 1 
FROM employees e
WHERE d.dept_id = e.dept_id
AND e.job_title IN ('Analyst','Manager')
);

-- Show the change in total monthly sales by region from January to February 2025.
WITH cte AS (
SELECT r.region_name, YEAR(s.sale_date) AS sale_year, 
SUM(CASE WHEN FORMAT(s.sale_date, 'MMMM') = 'January' THEN s.sale_amount ELSE 0  END) AS january_sales,
SUM(CASE WHEN FORMAT(s.sale_date, 'MMMM') = 'February' THEN s.sale_amount ELSE 0  END) AS february_sales
FROM sales s
JOIN customers c ON s.customer_id = c.customer_id
JOIN regions r ON c.region_id = r.region_id
GROUP BY r.region_name, YEAR(s.sale_date)
)
SELECT region_name, january_sales, february_sales, 
(january_sales - february_sales) AS sales_difference
FROM cte
WHERE sale_year = 2025;

-- For each customer, list the first product they ever purchased.
WITH sales_rank AS (
SELECT c.customer_name, p.prod_name, s.sale_date,
RANK() OVER(PARTITION BY c.customer_name ORDER BY s.sale_date) AS rnk
FROM customers c 
JOIN sales s ON c.customer_id = s.customer_id
JOIN products p ON s.prod_id = p.prod_id
)
SELECT customer_name, prod_name, sale_date
FROM sales_rank
WHERE rnk = 1;

-- Find any pair of customers from the same region who bought the same product on the same day.
SELECT c.customer_name AS customer_1, c1.customer_name AS customer_2 , r.region_name, p.prod_name, s.sale_date
FROM sales s
JOIN customers c ON s.customer_id = c.customer_id
JOIN regions r ON c.region_id = r.region_id
JOIN products p ON s.prod_id = p.prod_id
JOIN customers c1 ON c.customer_id = c1.customer_id AND c.region_id = c1.customer_id
JOIN sales s1 ON s.prod_id = s1.prod_id AND s.sale_date = s1.sale_date
WHERE c.customer_id < c1.customer_id;

-- Show the employee with the highest overall sale amount who is not a manager.
WITH highest_sale AS (
SELECT e.emp_name, e.job_title, SUM(s.sale_amount) AS total_amount,
RANK() OVER(ORDER BY SUM(s.sale_amount) DESC) AS rn
FROM employees e 
JOIN sales s ON e.emp_id = s.emp_id
WHERE e.job_title <> 'Manager'
GROUP BY e.emp_name, e.job_title
)
SELECT emp_name,job_title,total_amount
FROM highest_sale
WHERE rn = 1;

-- Which product category contributes the largest revenue share for each region?
WITH largest_revenue AS (
SELECT r.region_name, p.category, p.prod_name, SUM(s.sale_amount) AS highest_revenue,
RANK() OVER(PARTITION BY r.region_name ORDER BY SUM(s.sale_amount) DESC) AS rk
FROM sales s
JOIN products p ON s.prod_id = p.prod_id
JOIN customers c ON s.customer_id = c.customer_id
JOIN regions r ON c.region_id = r.region_id
GROUP BY r.region_name, p.category, p.prod_name
)
SELECT region_name, category, prod_name, highest_revenue
FROM largest_revenue
WHERE rk = 1;

-- List customers who have made purchases in three or more different regions.
SELECT c.customer_name, COUNT(DISTINCT r.region_name ) AS region_count
FROM customers c
JOIN sales s ON c.customer_id = s.customer_id
JOIN regions r ON c.region_id = r.region_id
GROUP BY c.customer_name
HAVING COUNT(DISTINCT r.region_name ) >= 3;

-- Show the department(s) whose employees have the highest combined salary but do not have any sales recorded in the sales table.
WITH no_sale AS (
SELECT d.dept_id, d.dept_name, SUM(e.salary) AS total_salary
FROM departments d
JOIN employees e ON d.dept_id = e.dept_id
WHERE e.emp_id NOT IN (SELECT DISTINCT emp_id FROM sales)
GROUP BY d.dept_id, d.dept_name
),
highest_total_salary AS (
SELECT dept_id, dept_name, total_salary,
RANK() OVER(ORDER BY total_salary DESC) AS salary_rank
FROM no_sale
)
SELECT dept_name
FROM highest_total_salary
WHERE salary_rank = 1;

-- For every department, find the sales made by the employee with the lowest salary.
WITH emp_salary AS (
SELECT d.dept_name, e.emp_id, e.emp_name, e.salary
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
),
lowest_salary AS (
SELECT dept_name, emp_id, emp_name, salary,
RANK() OVER(PARTITION BY dept_name ORDER BY salary ASC) AS rk
FROM emp_salary
)
SELECT ls.dept_name, ls.emp_name, ls.salary, SUM(s.sale_amount) AS total_salary
FROM lowest_salary ls
JOIN sales s ON ls.emp_id = s.emp_id
WHERE rk = 1
GROUP BY ls.dept_name, ls.emp_name, ls.salary;

