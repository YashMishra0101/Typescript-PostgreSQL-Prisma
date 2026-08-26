--#Procedure

A procedure is a reusable block of code stored inside PostgreSQL that performs a specific task.

--- What is a procedure in PostgreSQL?
--> A procedure is a reusable block of database logic stored in PostgreSQL that performs a specific task and can be executed using the CALL statement

--- Why do we use procedures?
--> They can provide reusable database-side logic, reduce repeated SQL, and can help centralize operations that need to run inside the database.

Procedure
   ↓
Reusable database operation
   ↓
Stored inside PostgreSQL
   ↓
CALL it whenever needed

----------

-->PL/pgSQL is PostgreSQL's procedural language. It provides programming features that standard SQL does not provide such as:

variables
IF / ELSE
loops
exception handling
multiple statements
more complex business logic

----------------------
-- PL/pgSQL 
-- PL = Procedural Language
-- pgSQL = PostgreSQL's SQL/procedural language

-----------------------

SQL
↓
Mainly SQL statements
↓
Simple database logic


PL/pgSQL
↓
SQL + programming logic
↓
IF, ELSE, variables, loops, exceptions, etc.

---Syntax of Procedure

CREATE PROCEDURE procedure_name(params)
LANGUAGE plpgsql
AS $$
BEGIN

---Your logic/code---

END;
$$;

---Examples

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    total_amount NUMERIC(10,2) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'pending'
);


CREATE PROCEDURE cancel_order(
    order_id_input INTEGER
)
LANGUAGE plpgsql
AS $$
BEGIN

    UPDATE orders
    SET status = 'cancelled'
    WHERE order_id = order_id_input
      AND status = 'pending';

END;
$$;

CALL cancel_order(1);


--#Functions

--- A function is a reusable block of code stored inside PostgreSQL that performs a specific task and returns a value.

Procedure → performs an operation
Function → performs an operation and returns a value

-->Important difference

---A procedure is normally executed with: 
CALL procedure_name(...);

---A function is normally called as part of a SQL expression: 
SELECT function_name(...);

--Example

Create Function add_two_numbers(
      firstOne NUMERIC,
      secondOne NUMERIC
)

RETURNS NUMERIC
LANGUAGE plpgsql AS $$ BEGIN
RETURN firstOne+secondOne;
END;
$$;

SELECT add_two_numbers(10,30)

