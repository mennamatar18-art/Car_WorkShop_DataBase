-- First View
go
CREATE or alter VIEW customer_view AS
SELECT
    id,
    first_name,
    middle_name,
    last_name,
    email
FROM customers;
go
-- Display First View
SELECT * FROM customer_view;


-- Second View using JOIN
go
CREATE or alter VIEW customer_invoice_view AS
SELECT
    c.id AS customer_id,
    c.first_name,
    c.middle_name,
    c.last_name,
    ca.plate_number,
    ca.Brand_name,
    i.id AS invoice_id,
    i.invoice_date
FROM customers c
JOIN cars ca
    ON c.id = ca.customer_id
JOIN invoices i
    ON ca.id = i.car_id;
go
-- Display Second View
SELECT * FROM customer_invoice_view;

-- Drop First View
DROP VIEW customer_view;