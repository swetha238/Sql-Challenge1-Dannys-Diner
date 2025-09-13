-- Question 8: What is the total items and amount spent for each member before they became a member?

WITH members_info AS (
    SELECT s.customer_id, s.order_date, s.product_id 
    FROM sales AS s
    INNER JOIN members AS m ON s.customer_id = m.customer_id
    WHERE s.order_date < m.join_date
)
SELECT n.customer_id, COUNT(*) AS total_items, SUM(m.price) AS amount_spent
FROM members_info AS n 
JOIN menu AS m ON n.product_id = m.product_id
GROUP BY n.customer_id
ORDER BY n.customer_id;