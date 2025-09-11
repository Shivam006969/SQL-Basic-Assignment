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

### SQL Commands

USE mavenmovies;

/*
1. Identify the primary keys and foreign keys in maven movies db. Discuss the differences.
	The Maven Movies database uses a combination of primary and foreign keys to define relationships between its tables and maintain data integrity.

Ans:
-- Primary Keys (PK):

A primary key is a column or a set of columns that uniquely identifies each row in a table. It's like a unique ID card for every record. It must contain unique values and cannot be NULL.
- actor table: actor_id
- address table: address_id
- category table: category_id
- city table: city_id

-- Foreign Keys (FK)**

A foreign key is a column or a set of columns in one table that references the primary key of another table. Its purpose is to link tables and enforce referential integrity 🔗. This ensures that the data in the foreign key column always corresponds to a valid record in the primary key table.
- address table: city_id (refers to city.city_id)
- city table: country_id (refers to country.country_id)
- customer table: store_id (refers to store.store_id), address_id (refers to address.address_id)
- film table: language_id (refers to language.language_id), original_language_id (refers to language.language_id)
*/

-- 2 - List all details of actors
SELECT * FROM actor;

-- 3 - List all customer information from DB.
SELECT * FROM customer;

-- 4 - List different countries.
SELECT DISTINCT country FROM country;

-- 5 - Display all active customers.
SELECT * FROM customer WHERE active = 1;

-- 6 - List of all rental IDs for customer with ID 1.
SELECT rental_id FROM rental WHERE customer_id = 1;

-- 7 - Display all the films whose rental duration is greater than 5.
SELECT * FROM film WHERE rental_duration > 5;

-- 8 - List the total number of films whose replacement cost is greater than $15 and less than $20.
SELECT COUNT(*) FROM film WHERE replacement_cost > 15 AND replacement_cost < 20;

-- 9 - Display the count of unique first names of actors.
SELECT COUNT(DISTINCT first_name) FROM actor;

-- 10 - Display the first 10 records from the customer table.
SELECT * FROM customer LIMIT 10;

-- 11 - Display the first 3 records from the customer table whose first name starts with ‘b’.
SELECT * FROM customer WHERE first_name LIKE 'B%' LIMIT 3;

-- 12 - Display the names of the first 5 movies which are rated as ‘G’.
SELECT title FROM film WHERE rating = 'G' LIMIT 5;

-- 13 - Find all customers whose first name starts with "a".
SELECT * FROM customer WHERE first_name LIKE 'A%';

-- 14 - Find all customers whose first name ends with "a".
SELECT * FROM customer WHERE first_name LIKE '%a';

-- 15 - Display the list of first 4 cities which start and end with ‘a’.
SELECT city FROM city WHERE city LIKE 'A%a' LIMIT 4;

-- 16 - Find all customers whose first name have "NI" in any position.
SELECT * FROM customer WHERE first_name LIKE '%NI%';

-- 17 - Find all customers whose first name have "r" in the second position.
SELECT * FROM customer WHERE first_name LIKE '_r%';

-- 18 - Find all customers whose first name starts with "a" and are at least 5 characters in length.
SELECT * FROM customer WHERE first_name LIKE 'A____%';

-- 19 - Find all customers whose first name starts with "a" and ends with "o".
SELECT * FROM customer WHERE first_name LIKE 'A%o';

-- 20 - Get the films with pg and pg-13 rating using IN operator.
SELECT * FROM film WHERE rating IN ('PG', 'PG-13');

-- 21 - Get the films with length between 50 to 100 using between operator.
SELECT * FROM film WHERE length BETWEEN 50 AND 100;

-- 22 - Get the top 50 actors using limit operator.
SELECT * FROM actor LIMIT 50;

-- 23 - Get the distinct film ids from inventory table.
SELECT DISTINCT film_id FROM inventory;

-- Basic Aggregate Functions
-- Question 1:
-- Retrieve the total number of rentals made in the Sakila database.
-- Hint: Use the COUNT() function.
SELECT COUNT(*) FROM rental;

-- Question 2:
-- Find the average rental duration (in days) of movies rented from the Sakila database.
-- Hint: Utilize the AVG() function.
SELECT AVG(rental_duration) FROM film;

-- String Functions
-- Question 3:
-- Display the first name and last name of customers in uppercase.
-- Hint: Use the UPPER() function.
SELECT UPPER(first_name), UPPER(last_name) FROM customer;

-- Question 4:
-- Extract the month from the rental date and display it alongside the rental ID.
-- Hint: Employ the MONTH() function.
SELECT rental_id, MONTH(rental_date) FROM rental;

-- GROUP BY
-- Question 5:
-- Retrieve the count of rentals for each customer (display customer ID and the count of rentals).
-- Hint: Use COUNT() in conjunction with GROUP BY.
SELECT customer_id, COUNT(rental_id) AS rental_count FROM rental GROUP BY customer_id;

-- Question 6:
-- Find the total revenue generated by each store.
-- Hint: Combine SUM() and GROUP BY.
SELECT store.store_id, SUM(payment.amount) AS total_revenue
FROM store
JOIN staff ON store.store_id = staff.store_id
JOIN payment ON staff.staff_id = payment.staff_id
GROUP BY store.store_id;

-- Question 7:
-- Determine the total number of rentals for each category of movies.
-- Hint: JOIN film_category, film, and rental tables, then use COUNT() and GROUP BY.
SELECT c.name, COUNT(r.rental_id) AS rental_count
FROM category c
JOIN film_category fc ON c.category_id = fc.category_id
JOIN inventory i ON fc.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
GROUP BY c.name;

-- Question 8:
-- Find the average rental rate of movies in each language.
-- Hint: JOIN film and language tables, then use AVG() and GROUP BY.
SELECT l.name, AVG(f.rental_rate) AS average_rental_rate
FROM language l
JOIN film f ON l.language_id = f.language_id
GROUP BY l.name;

-- Joins
-- Question 9:
-- Display the title of the movie, customer’s first name, and last name who rented it.
-- Hint: Use JOIN between the film, inventory, rental, and customer tables.
SELECT f.title, c.first_name, c.last_name
FROM film f
JOIN inventory i ON f.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
JOIN customer c ON r.customer_id = c.customer_id;

-- Question 10:
-- Retrieve the names of all actors who have appeared in the film "Gone with the Wind."
-- Hint: Use JOIN between the film_actor, film, and actor tables.
SELECT a.first_name, a.last_name
FROM actor a
JOIN film_actor fa ON a.actor_id = fa.actor_id
JOIN film f ON fa.film_id = f.film_id
WHERE f.title = '%Gone with the Wind%';

-- Question 11:
-- Retrieve the customer names along with the total amount they've spent on rentals.
-- Hint: JOIN customer, payment, and rental tables, then use SUM() and GROUP BY.
SELECT c.first_name, c.last_name, SUM(p.amount) AS total_spent
FROM customer c
JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name;

-- Question 12:
-- List the titles of movies rented by each customer in a particular city (e.g., 'London').
-- Hint: JOIN customer, address, city, rental, inventory, and film tables, then use GROUP BY.
SELECT c.first_name, c.last_name, f.title
FROM customer c
JOIN address a ON c.address_id = a.address_id
JOIN city ct ON a.city_id = ct.city_id
JOIN rental r ON c.customer_id = r.customer_id
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id
WHERE ct.city = 'London';

-- Advanced Joins and GROUP BY:
-- Question 13:
-- Display the top 5 rented movies along with the number of times they've been rented.
-- Hint: JOIN film, inventory, and rental tables, then use COUNT() and GROUP BY, and limit the results.
SELECT f.title, COUNT(r.rental_id) AS rental_count
FROM film f
JOIN inventory i ON f.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
GROUP BY f.title
ORDER BY rental_count DESC
LIMIT 5;

-- Question 14:
-- Determine the customers who have rented movies from both stores (store ID 1 and store ID 2).
-- Hint: Use JOINS with rental, inventory, and customer tables and consider COUNT() and GROUP BY.
SELECT c.customer_id, c.first_name, c.last_name
FROM customer c
JOIN rental r ON c.customer_id = r.customer_id
JOIN inventory i ON r.inventory_id = i.inventory_id
WHERE i.store_id IN (1, 2)
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING COUNT(DISTINCT i.store_id) = 2;

-- Window Functions:
-- Question 1:
-- Rank the customers based on the total amount they've spent on rentals.
SELECT
    customer_id,
    SUM(amount) AS total_spent,
    RANK() OVER (ORDER BY SUM(amount) DESC) AS customer_rank
FROM payment
GROUP BY customer_id;

-- Question 2:
-- Calculate the cumulative revenue generated by each film over time.
SELECT
    f.title,
    p.payment_date,
    p.amount,
    SUM(p.amount) OVER (PARTITION BY f.film_id ORDER BY p.payment_date) AS cumulative_revenue
FROM payment p
JOIN rental r ON p.rental_id = r.rental_id
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id
ORDER BY f.title, p.payment_date;

-- Question 3:
-- Determine the average rental duration for each film, considering films with similar lengths.
SELECT
    title,
    rental_duration,
    AVG(rental_duration) OVER (PARTITION BY length) AS avg_rental_duration_for_similar_length_films
FROM film;

-- Question 4:
-- Identify the top 3 films in each category based on their rental counts.
WITH FilmRentalCounts AS (
    SELECT
        fc.category_id,
        f.title,
        COUNT(r.rental_id) AS rental_count
    FROM film f
    JOIN film_category fc ON f.film_id = fc.film_id
    JOIN inventory i ON f.film_id = i.film_id
    JOIN rental r ON i.inventory_id = r.inventory_id
    GROUP BY fc.category_id, f.title
),
RankedFilms AS (
    SELECT
        category_id,
        title,
        rental_count,
        ROW_NUMBER() OVER (PARTITION BY category_id ORDER BY rental_count DESC) as rn
    FROM FilmRentalCounts
)
SELECT
    (SELECT name FROM category WHERE category_id = rf.category_id) AS category_name,
    title,
    rental_count
FROM RankedFilms rf
WHERE rn <= 3
ORDER BY category_name, rental_count DESC;

-- Question 5:
-- Calculate the difference in rental counts between each customer's total rentals and the average rentals
-- across all customers.
WITH CustomerRentalCounts AS (
    SELECT
        customer_id,
        COUNT(rental_id) AS total_rentals
    FROM rental
    GROUP BY customer_id
),
AverageRentals AS (
    SELECT AVG(total_rentals) AS avg_rentals FROM CustomerRentalCounts
)
SELECT
    crc.customer_id,
    crc.total_rentals,
    ar.avg_rentals,
    crc.total_rentals - ar.avg_rentals AS difference_from_average
FROM CustomerRentalCounts crc, AverageRentals ar;

-- Question 6:
-- Find the monthly revenue trend for the entire rental store over time.
SELECT
    DATE_FORMAT(payment_date, '%Y-%m') AS rental_month,
    SUM(amount) AS monthly_revenue
FROM payment
GROUP BY rental_month
ORDER BY rental_month;

-- Question 7:
-- Identify the customers whose total spending on rentals falls within the top 20% of all customers.
WITH CustomerTotalSpent AS (
    SELECT
        customer_id,
        SUM(amount) AS total_spent
    FROM payment
    GROUP BY customer_id
),
RankedCustomers AS (
    SELECT
        customer_id,
        total_spent,
        NTILE(5) OVER (ORDER BY total_spent DESC) AS percentile_group
    FROM CustomerTotalSpent
)
SELECT customer_id, total_spent
FROM RankedCustomers
WHERE percentile_group = 1
ORDER BY total_spent DESC;

-- Question 8:
-- Calculate the running total of rentals per category, ordered by rental count.
WITH RentalCountsByCategory AS (
    SELECT
        c.name AS category_name,
        COUNT(r.rental_id) AS rental_count
    FROM category c
    JOIN film_category fc ON c.category_id = fc.category_id
    JOIN inventory i ON fc.film_id = i.film_id
    JOIN rental r ON i.inventory_id = r.inventory_id
    GROUP BY c.name
)
SELECT
    category_name,
    rental_count,
    SUM(rental_count) OVER (ORDER BY rental_count DESC) AS running_total
FROM RentalCountsByCategory;

-- Question 9:
-- Find the films that have been rented less than the average rental count for their respective categories.
WITH FilmRentalCounts AS (
    SELECT
        f.film_id,
        f.title,
        fc.category_id,
        COUNT(r.rental_id) AS rental_count
    FROM film f
    JOIN film_category fc ON f.film_id = fc.film_id
    JOIN inventory i ON f.film_id = i.film_id
    JOIN rental r ON i.inventory_id = r.inventory_id
    GROUP BY f.film_id, f.title, fc.category_id
),
CategoryAverageRentals AS (
    SELECT
        category_id,
        AVG(rental_count) AS avg_category_rentals
    FROM FilmRentalCounts
    GROUP BY category_id
)
SELECT frc.title, frc.rental_count, car.avg_category_rentals
FROM FilmRentalCounts frc
JOIN CategoryAverageRentals car ON frc.category_id = car.category_id
WHERE frc.rental_count < car.avg_category_rentals
ORDER BY frc.rental_count DESC;

-- Question 10:
-- Identify the top 5 months with the highest revenue and display the revenue generated in each month.
SELECT
    EXTRACT(MONTH FROM payment_date) AS month,
    SUM(amount) AS total_revenue
FROM payment
GROUP BY month
ORDER BY total_revenue DESC
LIMIT 5;

-- Normalisation & CTE 

/* Question 1:
 * First Normal Form (1NF):
 * a. Identify a table in the Sakila database that violates 1NF. Explain how you would normalize it to achieve 1NF.
 * The `actor` table in the Sakila database is already in 1NF, as are most of the tables. A hypothetical violation would be if the `actor` table had a column like `contact_details` containing multiple values (e.g., 'email1, email2, phone1').
 * To normalize it to 1NF, you would need to create a new table, `actor_contact`, with columns `actor_id` (foreign key), `contact_type`, and `contact_value`, so that each row contains a single, atomic value. */

/* Question 2:
 * Second Normal Form (2NF):
 * a. Choose a table in Sakila and describe how you would determine whether it is in 2NF. If it violates 2NF, explain the steps to normalize it.
 * A table is in 2NF if it is in 1NF and all non-key attributes are fully functionally dependent on the primary key.
 * A hypothetical violation would be if the `film_actor` table had a primary key on `(actor_id, film_id)` but also included a non-key attribute like `actor_name`.
 * To normalize it to 2NF, you would move the `actor_name` to the `actor` table, where it is fully dependent on `actor_id` alone. This prevents data redundancy and update anomalies. */

/* Question 3:
 * Third Normal Form (3NF):
 * a. Identify a table in Sakila that violates 3NF. Describe the transitive dependencies present and outline the steps to normalize the table to 3NF.
 * The `customer` table has a transitive dependency. The `city_id` is dependent on `address_id`, and the `city` is dependent on `city_id`.
 * To normalize to 3NF, you would break the table into two: `address` and `city`. The `address` table would have `address_id` as the primary key and a foreign key to `city_id`. The `city` table would have `city_id` as the primary key and the `city` name. */

/* Question 4:
 * Normalization Process:
 * a. Take a specific table in Sakila and guide through the process of normalizing it from the initial unnormalized form up to at least 2NF.
 * The `film_actor` table is a good example. Let's assume an unnormalized version contains all data: `(film_id, actor_id, title, actor_name, actor_birth_date)`.
 * 1. First Normal Form (1NF): Ensure each column holds a single value. The hypothetical table already satisfies this.
 * 2. Second Normal Form (2NF): The primary key is `(film_id, actor_id)`. The `title` is dependent on `film_id`, and `actor_name` and `actor_birth_date` are dependent on `actor_id`. These are partial dependencies.
 * To achieve 2NF, you would decompose the table into three: `film` (with `film_id` and `title`), `actor` (with `actor_id`, `actor_name`, `actor_birth_date`), and `film_actor` (with `film_id`, `actor_id` and foreign keys to the other two tables). */

/* Question 5:
 * CTE Basics:
 * a. Write a query using a CTE to retrieve the distinct list of actor names and the number of films they have acted in from the actor and film_actor tables. */
WITH ActorFilmCounts AS (
    SELECT
        fa.actor_id,
        COUNT(fa.film_id) AS number_of_films
    FROM film_actor fa
    GROUP BY fa.actor_id
)
SELECT
    a.first_name,
    a.last_name,
    afc.number_of_films
FROM actor a
JOIN ActorFilmCounts afc ON a.actor_id = afc.actor_id;

/* Question 6:
 * CTE with Joins:
 * a. Create a CTE that combines information from the film and language tables to display the film title, language name, and rental rate. */
WITH FilmLanguageDetails AS (
    SELECT
        f.title,
        l.name AS language_name,
        f.rental_rate
    FROM film f
    JOIN language l ON f.language_id = l.language_id
)
SELECT * FROM FilmLanguageDetails;

/* Question 7:
 * CTE for Aggregation:
 * a. Write a query using a CTE to find the total revenue generated by each customer (sum of payments) from the customer and payment tables. */
WITH CustomerRevenue AS (
    SELECT
        c.customer_id,
        c.first_name,
        c.last_name,
        SUM(p.amount) AS total_revenue
    FROM customer c
    JOIN payment p ON c.customer_id = p.customer_id
    GROUP BY c.customer_id, c.first_name, c.last_name
)
SELECT * FROM CustomerRevenue;

/* Question 8:
 * CTE with Window Functions:
 * a. Utilize a CTE with a window function to rank films based on their rental duration from the film table. */
WITH FilmRentalRank AS (
    SELECT
        film_id,
        title,
        rental_duration,
        RANK() OVER (ORDER BY rental_duration DESC) AS rental_rank
    FROM film
)
SELECT * FROM FilmRentalRank;

/* Question 9:
 * CTE and Filtering:
 * a. Create a CTE to list customers who have made more than two rentals, and then join this CTE with the customer table to retrieve additional customer details. */
WITH FrequentCustomers AS (
    SELECT
        customer_id
    FROM rental
    GROUP BY customer_id
    HAVING COUNT(rental_id) > 2
)
SELECT
    c.first_name,
    c.last_name,
    c.email
FROM customer c
JOIN FrequentCustomers fc ON c.customer_id = fc.customer_id;

/* Question 10:
 * CTE for Date Calculations:
 * a. Write a query using a CTE to find the total number of rentals made each month, considering the rental_date from the rental table. */
WITH MonthlyRentals AS (
    SELECT
        DATE_FORMAT(rental_date, '%Y-%m') AS rental_month,
        COUNT(rental_id) AS number_of_rentals
    FROM rental
    GROUP BY rental_month
)
SELECT * FROM MonthlyRentals ORDER BY rental_month;

/* Question 11:
 * CTE and Self-Join:
 * a. Create a CTE to generate a report showing pairs of actors who have appeared in the same film together, using the film_actor table. */
WITH ActorPairs AS (
    SELECT
        fa1.film_id,
        fa1.actor_id AS actor1_id,
        fa2.actor_id AS actor2_id
    FROM film_actor fa1
    JOIN film_actor fa2 ON fa1.film_id = fa2.film_id AND fa1.actor_id < fa2.actor_id
)
SELECT
    f.title,
    a1.first_name AS actor1_first_name,
    a1.last_name AS actor1_last_name,
    a2.first_name AS actor2_first_name,
    a2.last_name AS actor2_last_name
FROM ActorPairs ap
JOIN film f ON ap.film_id = f.film_id
JOIN actor a1 ON ap.actor1_id = a1.actor_id
JOIN actor a2 ON ap.actor2_id = a2.actor_id
ORDER BY f.title;

/* Question 12:
 * CTE for Recursive Search:
 * a. Implement a recursive CTE to find all employees in the staff table who report to a specific manager, considering the reports_to column.
 * The Sakila database's `staff` table does not have a recursive structure (a `reports_to` column that references `staff_id` within the same table). Therefore, a recursive CTE cannot be implemented with this schema. This type of query is more common in databases with an organizational hierarchy structure.
 * The `staff` table has `manager_staff_id`, which is a foreign key to `staff_id`, which is a different way of showing a hierarchy than the `reports_to` column.
 * Assuming `reports_to` column exists in the staff table.
 * You would use a recursive CTE like this:
 * WITH RECURSIVE subordinates AS (
 * SELECT staff_id, first_name, last_name
 * FROM staff
 * WHERE reports_to IS NULL  -- This is the root manager
 * UNION ALL
 * SELECT s.staff_id, s.first_name, s.last_name
 * FROM staff s
 * JOIN subordinates sub ON s.reports_to = sub.staff_id
 * )
 * SELECT * FROM subordinates; */