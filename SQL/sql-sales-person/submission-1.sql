-- Write a SQL query to find the names of all salespeople who have not made any orders with the company named "CRIMSON".
SELECT name FROM sales_person 
WHERE sales_id NOT IN
(
    SELECT sales_id FROM
    orders AS o LEFT JOIN company AS c
    ON o.com_id = c.com_id
    WHERE c.name = 'CRIMSON'
)
