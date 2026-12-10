-- Write your query below
-- SELECT name FROM customers
-- WHERE id NOT IN
-- (SELECT customer_id FROM orders)

SELECT customers.name
FROM customers
LEFT JOIN orders ON customers.id = orders.customer_id
WHERE orders.id is null