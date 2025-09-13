-- Question 6: Which item was purchased first by the customer after they became a member?

WITH members_info AS (
    SELECT s.customer_id, s.order_date, s.product_id, 
           DENSE_RANK() OVER(PARTITION BY s.customer_id ORDER BY s.order_date) AS rnk 
    FROM sales AS s
    INNER JOIN members AS m ON s.customer_id = m.customer_id
    WHERE s.order_date > m.join_date
)
SELECT n.customer_id, m.product_name
FROM members_info AS n 
JOIN menu AS m ON n.product_id = m.product_id
WHERE rnk = 1
ORDER BY n.customer_id;