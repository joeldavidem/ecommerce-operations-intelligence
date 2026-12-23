-- This SQL query calculates the monthly revenue from delivered orders by joining the orders and order items datasets. It groups the results by month and sums the prices of the items to get the total revenue for each month.

SELECT
    date_trunc('month', CAST(o.order_purchase_timestamp AS TIMESTAMP)) AS month,
    SUM(i.price) AS revenue
FROM read_csv_auto('../data/raw/olist_orders_dataset.csv') o
JOIN read_csv_auto('../data/raw/olist_order_items_dataset.csv') i
    ON o.order_id = i.order_id
WHERE o.order_status = 'delivered'
GROUP BY month
ORDER BY month