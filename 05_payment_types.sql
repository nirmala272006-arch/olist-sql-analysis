-- Q5: Which payment types are used the most?
SELECT payment_type,
       COUNT(DISTINCT order_id) AS orders,
       ROUND(SUM(payment_value), 2) AS total_paid,
       ROUND(AVG(payment_value), 2) AS avg_payment
FROM olist_order_payments_dataset
GROUP BY payment_type
ORDER BY orders DESC;
