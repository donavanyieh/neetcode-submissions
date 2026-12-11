-- Write your query below

SELECT seller_name FROM seller
WHERE seller_id
NOT IN
(
    SELECT seller_id from orders
    GROUP BY seller_id, extract(year from sale_date)
    HAVING extract(year from sale_date) = 2020
)
ORDER BY seller_name ASC