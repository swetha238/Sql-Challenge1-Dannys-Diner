-- Question 5: Which item was the most popular for each customer?

WITH most_popular AS (
    SELECT s.customer_id, m.product_name, COUNT(*) AS order_count,
           DENSE_RANK() OVER(PARTITION BY s.customer_id ORDER BY COUNT(*) DESC) AS rnk
    FROM sales AS s
    JOIN menu AS m ON m.product_id = s.product_id
    GROUP BY s.customer_id, m.product_name
)
SELECT customer_id, product_name, order_count
FROM most_popular
WHERE rnk = 1;