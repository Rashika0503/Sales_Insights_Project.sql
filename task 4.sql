# Task 4: SQL for Data Analysis
# Objective: Use SQL queries to extract and analyze data from a database.
# Tools: MySQL Workbench 
# Dataset Used : SalesInsights_db

SELECT * FROM customers;
SELECT * FROM department;
SELECT * FROM employee;
SELECT * FROM employeers;
SELECT * FROM orders;
SELECT * FROM products;
SELECT * FROM returns;
SELECT * FROM sales;

-- 1. Display all records from customers table.
SELECT * FROM customers;

-- 2. Show employee names and salaries in descending order.
SELECT Name, Salary 
FROM employeers
ORDER BY Salary DESC;

-- 3. Find all products whose price is greater than 1000.
SELECT 
	p.product_name,
    s.price
FROM products p
JOIN sales s ON p.product_id = s.product_id
WHERE price > 1000;

-- 4. Count total customers.
SELECT COUNT(*) AS Total_Customers
FROM customers;

-- 5. Find average salary of employees.
SELECT AVG(Salary) AS average_salary
FROM employeers;

-- 6. Find total sales for each product.
SELECT
	product_id,
	SUM(price) AS Total_sales
FROM SALES
GROUP BY product_id;

-- 7. Show department-wise employee count.
SELECT 
	Department,
    count(EmployeeID) AS employee_count
FROM employeers
group by department;

-- 8. Find departments having more than 5 employees.
SELECT 
	Department,
    count(EmployeeID) AS employee_count
FROM employeers
GROUP BY department
HAVING count(EmployeeID) > 5;

-- 9. Display customer names with their order details (INNER JOIN).
SELECT 
	c.customer_name,
    o.order_id
from customers c
JOIN orders o ON c.customer_id = o.customer_id;	

-- 10. Display all customers even if they have no orders (LEFT JOIN).
SELECT 
	c.customer_name,
    o.order_id
from customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id;

-- 11. Find employees earning more than average salary (Subquery).
SELECT * FROM employee
WHERE Salary > (
		SELECT AVG(Salary) FROM employee
	);
    
-- 12. Find second highest salary.
SELECT MAX(salary) AS Second_Highest_Salary
FROM employee
WHERE salary < (
    SELECT MAX(salary)
    FROM employee
);

-- 13. Rank employees based on salary.
SELECT employee_name,
       salary,
       RANK() OVER(ORDER BY salary DESC) AS Ranking
FROM employee;

-- 13. Find the Top 3 Highest Paid Employees in Each Department
SELECT *
FROM (
    SELECT
        department_id,
        employee_name,
        salary,
        ROW_NUMBER() OVER (
            PARTITION BY department_id
            ORDER BY salary DESC
        ) AS rn
    FROM employee
) t
WHERE rn <= 3;

-- 14. Find Employees Earning More Than Their Department's Average Salary
SELECT
    e.employee_id,
    e.employee_name,
    e.salary,
    e.department_id
FROM employee e
WHERE e.salary >
(
    SELECT AVG(salary)
    FROM employee
    WHERE department_id = e.department_id
);

-- 15. Create a View for department-wise average salary.
CREATE VIEW Dept_Avg_Salary AS
SELECT department_id,
       AVG(salary) AS Avg_Salary
FROM employee
GROUP BY department_id;

-- View check 
select * from Dept_Avg_Salary;

-- 16. Create an Index on customer_id for faster search.
CREATE INDEX idx_customer
ON orders(customer_id);

-- Index check
SHOW INDEXES
FROM orders;

-- End of task
