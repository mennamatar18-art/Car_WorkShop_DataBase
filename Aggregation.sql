SELECT
    specialization,
    COUNT(*) AS MechanicsCount,
    AVG(salary) AS AverageSalary,
    MIN(salary) AS LowestSalary,
    MAX(salary) AS HighestSalary
FROM Mechanics
GROUP BY specialization
HAVING AVG(salary) > 18000;

select mechanic_id,count(*) as [num phones he have] from MechanicPhones
group by mechanic_id

select customer_id,count(*) as [num phones he have] from CustomerPhones
group by customer_id

select 
    AVG(unit_price) as [average prices],MAX(unit_price) as [max prices],MIN(unit_price) as [lowest part price] 
 from parts

select count(*) as [number of invoices] from Invoices