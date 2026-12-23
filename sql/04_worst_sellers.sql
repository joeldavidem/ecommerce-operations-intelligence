-- Worst sellers by late rate (minimum 50 delivered orders)
-- One row per order-seller first, so multi-item orders count once

WITH seller_orders AS (
    SELECT DISTINCT
        o.order_id,
        i.seller_id,
        CASE
            WHEN CAST(o.order_delivered_customer_date AS TIMESTAMP)
               > CAST(o.order_estimated_delivery_date AS TIMESTAMP)
            THEN 1 ELSE 0
        END AS is_late
    FROM read_csv_auto('../data/raw/olist_orders_dataset.csv') o
    JOIN read_csv_auto('../data/raw/olist_order_items_dataset.csv') i
        ON o.order_id = i.order_id
    WHERE o.order_status = 'delivered'
)
SELECT
    seller_id,
    AVG(is_late) AS late_rate,
    COUNT(*) AS orders
FROM seller_orders
GROUP BY seller_id
HAVING COUNT(*) >= 50
ORDER BY late_rate DESC
LIMIT 10;