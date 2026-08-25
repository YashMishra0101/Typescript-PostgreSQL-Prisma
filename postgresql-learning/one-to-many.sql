CREATE TABLE customers(
    customer_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE Not NULL
);

CREATE TABLE orders(
    orders_id SERIAL PRIMARY KEY,
    customer_id INTEGER  Not NULL, ---There is NO UNIQUE here, because we want the same customer ID to appear multiple times.
    total_amount NUMERIC(10,2) NOT NULL,

    FOREIGN key(customer_id),
    REFERENCES customers(customer_id)
);


INSERT INTO customers (customer_name, email)
VALUES
('Yashu', 'yashu@example.com'),
('Rahul', 'rahul@example.com'),
('Priya', 'priya@example.com');

INSERT INTO orders (customer_id, total_amount)
VALUES
(1, 2499.00),
(1, 1599.00),
(1, 4999.00),
(2, 899.00),
(2, 1299.00),
(3, 2999.00);