-- UPDATE 1: Update spare part price
UPDATE part
SET unit_price = 500
WHERE id = 1;

-- UPDATE 2: Update service price
UPDATE Services
SET unit_price = 750
WHERE id = 2;

-- DELETE 1: Delete a service from an invoice
DELETE FROM Invoice_Services
WHERE invoice_id = 1
AND service_id = 2;

-- DELETE 2: Delete a spare part from an invoice
DELETE FROM Invoice_Parts
WHERE invoice_id = 1
AND part_id = 3;

-- TRUNCATE 

-- Create a temporary copy of the part table
SELECT *
INTO temp_parts
FROM part;

-- Check table data
SELECT * FROM temp_parts;

-- Delete all records from the temporary table
TRUNCATE TABLE temp_parts;

-- Check that the table is empty
SELECT * FROM temp_parts;
