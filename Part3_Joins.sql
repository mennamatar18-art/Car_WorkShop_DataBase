USE CarWorkshop;
GO

SELECT c.id AS customer_id,
       c.first_name,
       c.last_name,
       ca.id AS car_id,
       ca.plate_number,
       ca.brand_name,
       ca.[model],
       i.id AS invoice_id,
       i.invoice_date
FROM Customers AS c
INNER JOIN Cars AS ca ON ca.customer_id = c.id
INNER JOIN Invoices AS i ON i.car_id = ca.id
ORDER BY i.invoice_date ASC;
GO

SELECT c.id AS customer_id,
       c.first_name,
       c.last_name,
       ca.id AS car_id,
       ca.plate_number,
       ca.brand_name
FROM Customers AS c
LEFT JOIN Cars AS ca ON ca.customer_id = c.id
ORDER BY c.id ASC;
GO

SELECT m.id AS mechanic_id,
       m.[name] AS mechanic_name,
       m.specialization,
       ivs.invoice_id,
       ivs.service_id,
       ivs.quantity
FROM Mechanics AS m
RIGHT JOIN InvoiceServices AS ivs ON ivs.mechanic_id = m.id
ORDER BY ivs.invoice_id ASC;
GO

SELECT p.id AS part_id,
       p.part_name,
       p.unit_price,
       ip.invoice_id,
       ip.quantity,
       ip.unit_price AS invoice_unit_price
FROM Parts AS p
FULL OUTER JOIN InvoiceParts AS ip ON ip.part_id = p.id
ORDER BY p.id ASC;
GO
