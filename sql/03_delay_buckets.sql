-- Review score by delay bucket: the later, the worse
SELECT
    CASE
        WHEN date_diff('day',
                CAST(o.order_estimated_delivery_date AS TIMESTAMP),
                CAST(o.order_delivered_customer_date AS TIMESTAMP)) <= 0
            THEN 'on time'
        WHEN date_diff('day',
                CAST(o.order_estimated_delivery_date AS TIMESTAMP),
                CAST(o.order_delivered_customer_date AS TIMESTAMP)) <= 3
            THEN '1-3 days late'
        WHEN date_diff('day',
                CAST(o.order_estimated_delivery_date AS TIMESTAMP),
                CAST(o.order_delivered_customer_date AS TIMESTAMP)) <= 7
            THEN '4-7 days late'
        ELSE '8+ days late'
    END AS delay_bucket,
    AVG(r.review_score) AS avg_review_score,
    COUNT(*) AS reviews
FROM read_csv_auto('../data/raw/olist_orders_dataset.csv') o
JOIN read_csv_auto('../data/raw/olist_order_reviews_dataset.csv') r
    ON o.order_id = r.order_id
WHERE o.order_status = 'delivered'
GROUP BY delay_bucket
ORDER BY
    CASE delay_bucket
        WHEN 'on time' THEN 1
        WHEN '1-3 days late' THEN 2
        WHEN '4-7 days late' THEN 3
        ELSE 4
    END;