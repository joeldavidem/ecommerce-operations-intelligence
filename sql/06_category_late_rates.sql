-- Late rate by product category (minimum 500 orders)
-- Category explains little: 5.4% to 9.7%, vs sellers 0-30%

WITH order_category AS (
    SELECT DISTINCT
        o.order_id,
        t.product_category_name_english AS category,
        CASE
            WHEN CAST(o.order_delivered_customer_date AS TIMESTAMP)
               > CAST(o.order_estimated_delivery_date AS TIMESTAMP)
            THEN 1 ELSE 0
        END AS is_late
    FROM read_csv_auto('../data/raw/olist_orders_dataset.csv') o
    JOIN read_csv_auto('../data/raw/olist_order_items_dataset.csv') i
        ON o.order_id = i.order_id
    JOIN read_csv_auto('../data/raw/olist_products_dataset.csv') p
        ON i.product_id = p.product_id
    LEFT JOIN read_csv_auto('../data/raw/product_category_name_translation.csv') t
        ON p.product_category_name = t.product_category_name
    WHERE o.order_status = 'delivered'
)
SELECT
    category,
    AVG(is_late) AS late_rate,
    COUNT(*) AS orders
FROM order_category
WHERE category IS NOT NULL
GROUP BY category
HAVING COUNT(*) >= 500
ORDER BY late_rate DESC
LIMIT 10;