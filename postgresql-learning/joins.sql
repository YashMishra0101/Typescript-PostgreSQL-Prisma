--- A JOIN is used to combine related data from two or more tables based on a related column.

create database joins;

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER,
    product_name VARCHAR(100) NOT NULL,
    total_amount NUMERIC(10,2) NOT NULL,

    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id)
);


INSERT INTO customers (customer_name, email)
VALUES
('Yashu', 'yashu@example.com'),
('Rahul', 'rahul@example.com'),
('Priya', 'priya@example.com'),
('Aman', 'aman@example.com');


INSERT INTO orders (customer_id, product_name, total_amount)
VALUES
(1, 'Laptop', 65000),
(1, 'Mouse', 1200),
(2, 'Keyboard', 2500),
(3, 'Monitor', 18000);


--->>Inner Join

--An INNER JOIN means: Give me only the rows where there is a matching value in BOTH tables means INNER JOIN returns only the rows that have matching values in both tables.


SELECT
    customers.customer_name,
    orders.product_name,
    orders.total_amount
FROM customers
INNER JOIN orders ON customers.customer_id = orders.customer_id;

or 

SELECT
    c.customer_name,
    o.product_name,
    o.total_amount
FROM customers AS c
INNER JOIN orders AS o ON c.customer_id = o.customer_id;

-- FROM customers means the query starts with the customers table and then JOIN brings in the matching rows from the orders table. Basically, it starts with the customers table and then connects to the other table using the JOIN condition.


--->>Left Join

--LEFT JOIN returns ALL rows from the left table, and the matching rows from the right table.

-- What's the diff ?
-- INNER JOIN returns only matching rows from "both" tables.
-- LEFT JOIN returns ALL rows from the left table (all the rows) and the matching rows from the right table.
-- INNER JOIN = matching data only
-- LEFT JOIN = keep everything from the left table
-- If there is no match in the right table, PostgreSQL returns NULL for the right-table columns.


SELECT 
   customers.customer_name,
   orders.product_name,
   orders.total_amount
FROM customers
LEFT JOIN orders ON customers.customer_id=orders.customer_id;


---Using aliases (Both are same)


SELECT 
   c.customer_name,
   o.product_name,
   o.total_amount
FROM customers c
LEFT JOIN orders o ON c.customer_id=o.customer_id;


--->>Right Join

--RIGHT JOIN returns all rows from the right table and the matching rows from the left table. If there is no match in the left table, PostgreSQL returns NULL for the left-table columns.


SELECT
    customers.customer_name,
    orders.product_name,
    orders.total_amount
FROM customers
RIGHT JOIN orders
    ON customers.customer_id = orders.customer_id;

---Using aliases (Both are same)


SELECT
    c.customer_name,
    o.product_name,
    o.total_amount
FROM customers c
RIGHT JOIN orders o
    ON c.customer_id = o.customer_id;


--->>Full Join

-- LEFT JOIN → keeps everything from the left table.
-- RIGHT JOIN → keeps everything from the right table.
-- FULL OUTER JOIN keeps everything from BOTH table
-- So FULL OUTER JOIN returns all rows from both tables. Matching rows are combined and unmatched rows from either table contain NULL for the columns of the other table.

SELECT
    customers.customer_name,
    orders.product_name,
    orders.total_amount
FROM customers
FULL OUTER JOIN orders
    ON customers.customer_id = orders.customer_id;

--Alias version

SELECT
    c.customer_name,
    o.product_name,
    o.total_amount
FROM customers c
FULL OUTER JOIN orders o
    ON c.customer_id = o.customer_id;


--->>CROSS JOIN

-- A CROSS JOIN creates every possible combination of rows between two tables.

-- CROSS JOIN returns the Cartesian product of two tables, meaning every row from the first table is combined with every row from the second table. 
-- (A Cartesian product means every row from the first table is combined with every row from the second table.)

CREATE TABLE colors (
    color_id SERIAL PRIMARY KEY,
    color_name VARCHAR(50) NOT NULL
);

CREATE TABLE sizes (
    size_id SERIAL PRIMARY KEY,
    size_name VARCHAR(20) NOT NULL
);

INSERT INTO colors (color_name)
VALUES
('Black'),
('White'),
('Blue');

INSERT INTO sizes (size_name)
VALUES
('S'),
('M'),
('L');

SELECT
    colors.color_name,
    sizes.size_name
FROM colors
CROSS JOIN sizes;

-- 3 colors × 3 sizes = 9 rows.

-- With a CROSS JOIN, there is normally no ON condition, because we're not looking for matching rows, We're saying, Give me every possible combination.


--->>Self Join

-- SELF JOIN is used to join a table with itself, usually when rows in the same table have a relationship with other rows in that table.
-- SELF JOIN allows you to retrieve relationships between rows within the same table.
-- Whenever you see a table where a column points back to the same table's primary key, think, SELF JOIN may be useful here.

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    manager_id INTEGER,

    FOREIGN KEY (manager_id)
        REFERENCES employees(employee_id)
);

INSERT INTO employees (employee_name, manager_id)
VALUES
('Sarah', NULL),
('Mike', 1),
('John', 2),
('Alex', 2),
('Emma', 3);


SELECT
    e.employee_name AS employee,
    m.employee_name AS manager
FROM employees e
JOIN employees m
    ON e.manager_id = m.employee_id;