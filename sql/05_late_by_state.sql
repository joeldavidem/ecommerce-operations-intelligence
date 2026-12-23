-- Late rate by customer state (minimum 500 delivered orders)
SELECT
    c.customer_state,
    AVG(CASE
        WHEN CAST(o.order_delivered_customer_date AS TIMESTAMP)
           > CAST(o.order_estimated_delivery_date AS TIMESTAMP)
        THEN 1 ELSE 0 END) AS late_rate,
    COUNT(*) AS orders
FROM read_csv_auto('../data/raw/olist_orders_dataset.csv') o
JOIN read_csv_auto('../data/raw/olist_customers_dataset.csv') c
    ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_state
HAVING COUNT(*) >= 500
ORDER BY late_rate DESC;