-- Question 3: What was the first item from the menu purchased by each customer?

WITH first_order AS (
    SELECT s.customer_id, m.product_name, 
           DENSE_RANK() OVER(PARTITION BY s.customer_id ORDER BY s.order_date) AS rn
    FROM sales AS s
    INNER JOIN menu AS m ON s.product_id = m.product_id
)
SELECT customer_id, product_name
FROM first_order
WHERE rn = 1
GROUP BY customer_id, product_name;