
USE CarWorkshop;
GO

-- ==========================================
-- Part 2: SELECT & Subqueries
-- ==========================================


-- Query 1: SELECT with column and table aliases
-- Using LIKE, OR and ORDER BY ASC

SELECT
    C.id AS CustomerID,
    C.first_name AS FirstName,
    C.last_name AS LastName,
    C.email AS CustomerEmail
FROM Customers AS C
WHERE C.first_name LIKE 'm%'
OR C.last_name LIKE 'a%'
ORDER BY C.first_name ASC;
GO


-- Query 2: WHERE with BETWEEN, IN and AND
-- Using table and column aliases
-- ORDER BY DESC

SELECT
    P.id AS PartID,
    P.part_name AS PartName,
    P.unit_price AS PartPrice,
    P.stock_quantity AS AvailableQuantity
FROM Parts AS P
WHERE P.unit_price BETWEEN 300 AND 1500
AND P.stock_quantity IN (2, 5, 15, 20)
ORDER BY P.unit_price DESC;
GO


-- Query 3: Subquery
-- Find parts with prices above the average part price

SELECT
    P.id AS PartID,
    P.part_name AS PartName,
    P.unit_price AS PartPrice
FROM Parts AS P
WHERE P.unit_price > (
    SELECT AVG(P2.unit_price)
    FROM Parts AS P2
)
ORDER BY P.unit_price DESC;
GO
