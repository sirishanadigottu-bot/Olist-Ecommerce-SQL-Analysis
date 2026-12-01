

25. Rank sellers based on their total revenue using RANK().
SELECT
    seller_id,
    SUM(CAST(price AS NUMERIC)) AS total_revenue,
    RANK() OVER (
        ORDER BY SUM(CAST(price AS NUMERIC)) DESC
    ) AS seller_rank
FROM order_items
GROUP BY seller_id;


26. Find the top 3 highest-revenue sellers in each state using ROW_NUMBER() and PARTITION BY.
WITH seller_revenue AS (
    SELECT
        s.seller_id,
        s.seller_state,
        SUM(CAST(oi.price AS NUMERIC)) AS total_revenue
    FROM sellers s
    INNER JOIN order_items oi
        ON s.seller_id = oi.seller_id
    GROUP BY s.seller_id, s.seller_state
),
seller_ranking AS (
    SELECT
        seller_id,
        seller_state,
        total_revenue,
        ROW_NUMBER() OVER (
            PARTITION BY seller_state
            ORDER BY total_revenue DESC
        ) AS seller_rank
    FROM seller_revenue
)
SELECT *
FROM seller_ranking
WHERE seller_rank <= 3
ORDER BY seller_state, seller_rank;

27. Calculate the running total of payments over time using a window function.
SELECT
    order_id,
    payment_value,
    payment_date,
    SUM(payment_value) OVER (
        ORDER BY payment_date
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_total
FROM (
    SELECT
        o.order_id,
        CAST(op.payment_value AS NUMERIC) AS payment_value,
        CAST(o.order_purchase_timestamp AS TIMESTAMP) AS payment_date
    FROM orders o
    INNER JOIN order_payments op
        ON o.order_id = op.order_id
) AS payment_data
ORDER BY payment_date;

 













  
