SELECT 
    c.customer_id,
    c.full_name,
    COUNT(o.order_id) AS total_orders,
    ROUND(AVG(order_total.total_amount), 2) AS avg_check
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN (
    SELECT 
        oi.order_id,
        SUM(oi.quantity * oi.unit_price) AS total_amount
    FROM order_items oi
    GROUP BY oi.order_id
) AS order_total ON o.order_id = order_total.order_id
GROUP BY c.customer_id, c.full_name
HAVING COUNT(o.order_id) >= 5
   AND AVG(order_total.total_amount) > 5000;