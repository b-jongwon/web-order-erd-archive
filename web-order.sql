-- Reconstructed educational schema, 2026-12-29.
-- Only an interpretation of the ER diagram. This is not the original submission.
PRAGMA foreign_keys = ON;
CREATE TABLE customer (customer_id INTEGER PRIMARY KEY, name TEXT, address TEXT, zip_code TEXT);
CREATE TABLE employee (employee_id INTEGER PRIMARY KEY, name TEXT, department_name TEXT, zip_code TEXT);
CREATE TABLE part (part_id INTEGER PRIMARY KEY, part_name TEXT, price REAL, quantity_in_stock INTEGER);
CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customer(customer_id),
    employee_id INTEGER NOT NULL REFERENCES employee(employee_id),
    date_of_receipt DATE,
    expected_ship_date DATE,
    actual_delivery_date DATE
);
CREATE TABLE order_item (
    order_id INTEGER NOT NULL REFERENCES orders(order_id),
    part_id INTEGER NOT NULL REFERENCES part(part_id),
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    PRIMARY KEY (order_id, part_id)
);
-- The requirement of at least one item per order must also be checked at checkout.
