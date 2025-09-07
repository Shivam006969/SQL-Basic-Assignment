CREATE DATABASE assignment;
USE assignment;

/*
1. Create a table called employees with the following structure?

  - emp_id (integer, should not be NULL and should be a primary key)Q
  - emp_name (text, should not be NULL)Q
  - age (integer, should have a check constraint to ensure the age is at least 18)Q
  - email (text, should be unique for each employee)Q
  - salary (decimal, with a default value of 30,000).

 Write the SQL query to create the above table with all constraints.
*/

CREATE TABLE employees (
emp_id INT PRIMARY KEY,
emp_name VARCHAR(40) NOT NULL,
age INT CHECK (age >= 18),
email VARCHAR(40) UNIQUE,
salary DECIMAL DEFAULT 30000
 );
 
 /*
 2. Explain the purpose of constraints and how they help maintain data integrity in a database. Provide
	examples of common types of constraints.

Ans:    
	Constraints are rules applied to columns or tables that ensure the accuracy, consistency, and validity of the data. They act as gatekeepers, rejecting any data that doesn't follow the rules we've defined.
	Why They Matter:
	- Prevent invalid data (e.g., negative salaries, duplicate emails)
	- Enforce business logic (e.g., age must be ≥ 18)
	- Maintain relationships between tables (e.g., foreign keys)
	- Reduce bugs and cleanup by catching issues early

	Common types of constraints:
	Constraints acts like data validation:
	- We can’t submit a form without filling required fields (NOT NULL)
	- We can’t use the same username twice (UNIQUE)
	- We must be over 18 to register (CHECK)
	- Our account is linked to your profile (FOREIGN KEY)

 */
 
 /*
 3. Why would you apply the NOT NULL constraint to a column? Can a primary key contain NULL values? Justify
	your answer.
    
Ans:
	The NOT NULL constraint ensures that a column must contain a value—no blanks.
    Purpose:
	- Prevents incomplete records (e.g., an employee without a name).
	- Enforces required fields in business logic.
	- Helps avoid unexpected behavior in queries and joins.
    
	Can a Primary Key Contain NULL?
	Absolutely not. A primary key must be:
	- Unique: No two rows can share the same key
	- Not Null: Every row must have a key
	Why NULL is Forbidden:
	- NULL represents “unknown” or “missing”—we can’t uniquely identify a row with something unknown.
	- SQL treats NULL as non-comparable, so two NULLs aren’t equal. That breaks the uniqueness rule.
 */
 
 /*
 4. Explain the steps and SQL commands used to add or remove constraints on an existing table. Provide an
	example for both adding and removing a constraint.
    
Ans:
	Constraints aren’t just for table creation—they can be added or removed later using ALTER TABLE. Think of it like retrofitting a building with new safety rules or removing outdated ones.
    Here's how to do it:
 */
ALTER TABLE employees ADD CONSTRAINT unique_name UNIQUE (emp_name); -- For adding constraint
ALTER TABLE employees DROP CONSTRAINT unique_name; -- For removing constraint

/*
5. Explain the consequences of attempting to insert, update, or delete data in a way that violates constraints.
	Provide an example of an error message that might occur when violating a constraint.
    
Ans:
	Trying to insert data that breaks a rule—like a duplicate primary key or a missing required field—will result in rejection.
    
    Insertion Failures: If we try to INSERT a new row that violates a constraint, the entire row will be rejected. For example, trying to insert an employee with an age of 15 (when there's a CHECK (age >= 18) constraint) will cause the insertion to fail completely.
	Update Failures: If we try to UPDATE a row in a way that would violate a constraint, the change will not be applied. For instance, attempting to change an employee's salary to a negative number or their email to one that already exists would be blocked.
    Deletion Failures: This is most common with FOREIGN KEY constraints. If we try to DELETE a row from a "parent" table that is referenced by rows in a "child" table, the deletion will be blocked to prevent "orphaned" records. For example, you can't delete a customer record if there are still orders associated with that customer.
*/

/*
6. You created a products table without constraints as follows:

	CREATE TABLE products (
		product_id INT,
		product_name VARCHAR(50),
		price DECIMAL(10, 2));
	Now, you realise that?
    - The product_id should be a primary keyQ
    - The price should have a default value of 50.00
*/
CREATE TABLE products (
	product_id INT,
	product_name VARCHAR(50),
	price DECIMAL(10, 2)
);
ALTER TABLE products ADD PRIMARY KEY (product_id); -- This creates the Primary Key in the table
ALTER TABLE products MODIFY price DECIMAL(10, 2) DEFAULT 50.00; -- This will add default value to the price column

/*
7. You have two tables:
	Write a query to fetch the student_name and class_name for each student using an INNER JOIN.
    
Ans:
	Here I've to first create the given table:
*/
-- Students table
CREATE TABLE Students (
    student_id INT,
    student_name VARCHAR(50),
    class_id INT
);

-- Classes table
CREATE TABLE Classes (
    class_id INT,
    class_name VARCHAR(50)
);

-- Insert into Students
INSERT INTO Students (student_id, student_name, class_id) VALUES
(1, 'Alice', 101),
(2, 'Bob', 102),
(3, 'Charlie', 101);

-- Insert into Classes
INSERT INTO Classes (class_id, class_name) VALUES
(101, 'Math'),
(102, 'Science'),
(103, 'History');

-- Joining both the table using inner join
SELECT s.student_name, c.class_name
FROM Students s
INNER JOIN Classes c ON s.class_id = c.class_id;

/*
8. Consider the following three tables:
	Write a query that shows all order_id, customer_name, and product_name, ensuring that all products are listed even if they are not associated with an order 
	
    Hint: (use INNER JOIN and LEFT JOIN).
    
Ans:
	Here I also have to create these three tables:
*/
CREATE DATABASE assignment_;
USE assignment_;
-- Customers table
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50)
);

-- Orders table
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    order_date DATE,
    customer_id INT,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

-- Products table
CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    order_id INT
);

-- Insert into Customers
INSERT INTO Customers (customer_id, customer_name) VALUES
(101, 'Alice'),
(102, 'Bob');

-- Insert into Orders
INSERT INTO Orders (order_id, order_date, customer_id) VALUES
(1, '2024-01-01', 101),
(2, '2024-01-03', 102);

-- Insert into Products
INSERT INTO Products (product_id, product_name, order_id) VALUES
(1, 'Laptop', 1),
(2, 'Phone', NULL);

SELECT 
    p.order_id,
    c.customer_name,
    p.product_name
FROM Products p
LEFT JOIN Orders o ON p.order_id = o.order_id
INNER JOIN Customers c ON o.customer_id = c.customer_id;

/*
 9. Given the following tables:
	Write a query to find the total sales amount for each product using an INNER JOIN and the SUM() function.
    
Ans:
*/
CREATE DATABASE _assignment_;
USE _assignment_;
-- Products table
CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50)
);

-- Sales table
CREATE TABLE Sales (
    sale_id INT PRIMARY KEY,
    product_id INT,
    amount INT,
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- Insert into Products
INSERT INTO Products (product_id, product_name) VALUES
(101, 'Laptop'),
(102, 'Phone');

-- Insert into Sales
INSERT INTO Sales (sale_id, product_id, amount) VALUES
(1, 101, 500),
(2, 101, 200),
(3, 101, 700);

SELECT 
    p.product_name,
    SUM(s.amount) AS total_sales
FROM Products p
INNER JOIN Sales s ON p.product_id = s.product_id
GROUP BY p.product_name;

/*
10. Write a query to display the order_id, customer_name, and the quantity of products ordered by each customer using an INNER JOIN between all three tables.
*/
-- Customers table
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50)
);

-- Orders table
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    order_date DATE,
    customer_id INT,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

-- Order_Details table
CREATE TABLE Order_Details (
    order_id INT,
    product_id INT,
    quantity INT
);

-- Insert into Customers
INSERT INTO Customers (customer_id, customer_name) VALUES
(1, 'Alice'),
(2, 'Bob');

-- Insert into Orders
INSERT INTO Orders (order_id, order_date, customer_id) VALUES
(1, '2024-01-02', 1),
(2, '2024-01-05', 2);

-- Insert into Order_Details
INSERT INTO Order_Details (order_id, product_id, quantity) VALUES
(1, 101, 2),
(1, 102, 1),
(2, 101, 3);

SELECT 
    o.order_id,
    c.customer_name,
    SUM(od.quantity) AS total_quantity
FROM Orders o
INNER JOIN Customers c ON o.customer_id = c.customer_id
INNER JOIN Order_Details od ON o.order_id = od.order_id
GROUP BY o.order_id, c.customer_name;
