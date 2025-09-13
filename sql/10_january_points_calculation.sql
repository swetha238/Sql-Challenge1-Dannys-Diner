-- Question 10: In the first week after a customer joins the program (including their join date) they earn 2x points on all items, not just sushi - how many points do customer A and B have at the end of January?

WITH date_cte AS (
    SELECT customer_id, join_date, join_date + 6 AS valid_date, 
           DATE_TRUNC('month', '2021-01-31'::date) + INTERVAL '1 month' - INTERVAL '1 day' AS last_date 
    FROM members
)
SELECT s.customer_id, 
       SUM(CASE 
           WHEN m.product_name = 'sushi' THEN m.price * 20 
           WHEN s.order_date >= d.join_date AND s.order_date <= d.valid_date THEN m.price * 20 
           ELSE m.price * 10 
       END) AS total_points
FROM sales AS s 
INNER JOIN date_cte AS d ON s.customer_id = d.customer_id 
    AND s.order_date >= d.join_date 
    AND s.order_date <= d.last_date
INNER JOIN menu AS m ON s.product_id = m.product_id
GROUP BY s.customer_id
ORDER BY s.customer_id;