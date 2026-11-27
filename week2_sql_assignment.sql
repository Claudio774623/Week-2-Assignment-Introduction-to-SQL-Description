-- ============================================================
-- Week 2 Assignment: Introduction to SQL
-- Database: sales
-- ============================================================

-- ------------------------------------------------------------
-- Setup
-- ------------------------------------------------------------
SHOW DATABASES;      -- confirm "sales" is listed
USE sales;
SELECT DATABASE();   -- confirm the active database
SHOW TABLES;         -- payments, orders, employees, offices, products

-- ------------------------------------------------------------
-- Question 1: Retrieve Payment Information
-- Selects only the three requested columns from payments.
-- ------------------------------------------------------------
SELECT checkNumber, paymentDate, amount
FROM payments;

-- ------------------------------------------------------------
-- Question 2: Find Orders in Process
-- WHERE keeps only 'In Process' orders; newest orders first.
-- ------------------------------------------------------------
SELECT orderDate, requiredDate, status
FROM orders
WHERE status = 'In Process'
ORDER BY orderDate DESC;

-- ------------------------------------------------------------
-- Question 3: Find Sales Representatives
-- Filter by job title; sort by employeeNumber, highest first.
-- (Sorting by a column not in the SELECT list is allowed.)
-- ------------------------------------------------------------
SELECT firstName, lastName, email
FROM employees
WHERE jobTitle = 'Sales Rep'
ORDER BY employeeNumber DESC;

-- ------------------------------------------------------------
-- Question 4: Retrieve Office Information
-- All columns and all records from offices.
-- ------------------------------------------------------------
SELECT *
FROM offices;

-- ------------------------------------------------------------
-- Question 5: Retrieve the Five Cheapest Products
-- Sort by buyPrice ascending and keep only the first 5 rows.
-- ------------------------------------------------------------
SELECT productName, quantityInStock
FROM products
ORDER BY buyPrice ASC
LIMIT 5;

-- ------------------------------------------------------------
-- Troubleshooting (optional)
-- ------------------------------------------------------------
-- DESCRIBE employees;                  -- check exact column names
-- SELECT DISTINCT status FROM orders;  -- check stored status values
-- SELECT DISTINCT jobTitle FROM employees;
