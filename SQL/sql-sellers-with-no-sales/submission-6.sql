-- Write your query below

-- SELECT seller_name FROM seller
-- WHERE seller_id
-- NOT IN
-- (
--     SELECT seller_id from orders
--     GROUP BY seller_id, extract(year from sale_date)
--     HAVING extract(year from sale_date) = 2020
-- )
-- ORDER BY seller_name ASC

SELECT seller_name FROM
seller AS s LEFT JOIN  orders AS o
ON s.seller_id = o.seller_id
AND EXTRACT(year from o.sale_date) = 2020
WHERE order_id IS NULL
ORDER BY seller_name ASC