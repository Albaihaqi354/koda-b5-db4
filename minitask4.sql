WITH one_sales AS(
    select product, SUM(quantity) AS total_quantity
    FROM sales
    GROUP BY product
)
SELECT s.customer_id, s.product 
from sales AS s
JOIN one_sales AS ps ON s.product = ps.product
WHERE ps.total_quantity = 1;