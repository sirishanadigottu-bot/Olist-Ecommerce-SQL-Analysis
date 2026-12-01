

 
28. Revenue Analysis: Identify the top 5 product categories generating the highest revenue.
SELECT
    ct.product_category_name_english AS category,
    SUM(CAST(oi.price AS NUMERIC)) AS total_revenue
FROM order_items oi
INNER JOIN products p
    ON oi.product_id = p.product_id
INNER JOIN category_translation ct
    ON p.product_category_name = ct.product_category_name
GROUP BY ct.product_category_name_english
ORDER BY total_revenue DESC
LIMIT 5;


29. Customer Analysis: Identify the top 10 customers based on their total spending.
SELECT
    c.customer_unique_id,
    SUM(CAST(oi.price AS NUMERIC)) AS total_spending
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY c.customer_unique_id
ORDER BY total_spending DESC
LIMIT 10;



30. Seller Performance Analysis: Identify the top 5 sellers based on revenue and analyse their order volume and average item price.
SELECT
    s.seller_id,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    SUM(CAST(oi.price AS NUMERIC)) AS total_revenue,
    AVG(CAST(oi.price AS NUMERIC)) AS average_item_price
FROM sellers s
INNER JOIN order_items oi
    ON s.seller_id = oi.seller_id
GROUP BY s.seller_id
ORDER BY total_revenue DESC
LIMIT 5;












  
