-- Question 1: What is the total amount each customer spent at the restaurant?

SELECT s.customer_id, SUM(m.price) AS total_spent
FROM sales AS s
JOIN menu AS m ON m.product_id = s.product_id
GROUP BY s.customer_id
ORDER BY s.customer_id;