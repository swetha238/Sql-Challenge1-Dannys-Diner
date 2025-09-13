-- Question 4: What is the most purchased item on the menu and how many times was it purchased by all customers?

SELECT m.product_name, COUNT(s.product_id) AS purchase_count
FROM sales AS s
JOIN menu AS m ON m.product_id = s.product_id
GROUP BY s.product_id, m.product_name
ORDER BY COUNT(s.product_id) DESC
LIMIT 1;