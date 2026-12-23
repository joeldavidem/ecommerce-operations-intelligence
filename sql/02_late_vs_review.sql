-- Average review score: on-time vs late deliveries
   
SELECT
    CASE
        WHEN CAST(o.order_delivered_customer_date AS TIMESTAMP)
           > CAST(o.order_estimated_delivery_date AS TIMESTAMP)
        THEN 'late'
        ELSE 'on time'
    END AS delivery_status,
    AVG(r.review_score) AS avg_review_score,
    COUNT(*) AS reviews
FROM read_csv_auto('../data/raw/olist_orders_dataset.csv') o
JOIN read_csv_auto('../data/raw/olist_order_reviews_dataset.csv') r
    ON o.order_id = r.order_id
WHERE o.order_status = 'delivered'
GROUP BY delivery_status
ORDER BY delivery_status