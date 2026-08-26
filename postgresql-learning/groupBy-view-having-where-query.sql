-->> VIEW QUERY

--A view is a virtual table created from a saved SQL query. It allows us to reuse a complex query as if it were a table.

SELECT
    c.customer_name,
    o.product_name,
    o.total_amount
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id;


--👆👉Instead of writing that JOIN every time, you can create a view:

CREATE VIEW customer_orders AS
SELECT
    c.customer_name,
    o.product_name,
    o.total_amount
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id;

---Now you can simply do: 
SELECT * FROM customer_orders;

-

--> ============================================================
--> WHERE, GROUP BY & HAVING
--> ============================================================


-- 1. WHERE
-- WHERE is used to filter individual rows before grouping happens.
--
-- Example:
-- WHERE total_amount > 1000
-- → keeps only individual orders whose amount is greater than 1000.


-- 2. GROUP BY
-- GROUP BY groups rows that have the same value in one or more columns, allowing aggregate functions such as SUM(), COUNT(), AVG(), MIN(), and MAX() to calculate a result for each group.

-- Example:
-- GROUP BY customer_id
-- → groups all orders belonging to the same customer.


-- 3. HAVING
-- HAVING is used to filter groups after GROUP BY.
-- It is commonly used with aggregate functions.
--
-- Example:
-- HAVING SUM(total_amount) > 10000
-- → keeps only customers whose grouped total exceeds 10000.


-- ============================================================
--> IMPORTANT DIFFERENCE
-- ============================================================

-- WHERE  → filters individual rows BEFORE grouping.
-- GROUP BY → creates groups.
-- HAVING → filters groups AFTER grouping.


-- ============================================================
-- QUERY EXECUTION FLOW
-- ============================================================

-- WHERE
--   ↓
-- GROUP BY
--   ↓
-- HAVING
--   ↓
-- SELECT


-- ============================================================
-- QUICK INTERVIEW DEFINITIONS
-- ============================================================

-- WHERE: Filters individual rows before grouping.

-- GROUP BY: GROUP BY is used to group rows with the same value so we can perform aggregate calculations like SUM, COUNT, or AVG for each group.

-- HAVING: Filters groups after GROUP BY, usually based on an aggregate condition.


-- 🤚👉 Yaar, GPT kar lena. GROUP BY, HAVING aur WHERE kaafi easy hain, samajh aa jayega. In sab ka explanation add karenge toh notes kaafi lengthy ho jayenge.