-- Write your query below
-- SELECT 
--     e.left_operand,
--     e.operator,
--     e.right_operand,
--     v1.value AS left_val,
--     v2.value AS right_val
-- FROM expressions e
-- LEFT JOIN variables v1 ON v1.name = e.left_operand
-- LEFT JOIN variables v2 ON v2.name = e.right_operand;

SELECT
    e.left_operand,
    e.operator,
    e.right_operand,
    CASE
        WHEN e.operator = '=' AND lv.value = rv.value THEN 'true'
        WHEN e.operator = '<' AND lv.value < rv.value THEN 'true'
        WHEN e.operator = '>' AND lv.value > rv.value THEN 'true'
        ELSE 'false'
    END AS value
FROM expressions as e
LEFT JOIN variables lv ON lv.name = e.left_operand
LEFT JOIN variables rv ON rv.name = e.right_operand