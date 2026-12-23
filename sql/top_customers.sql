SELECT c.name,
       COUNT(o.id)                       AS order_count,
       SUM(o.quantity * o.unit_price)    AS total_spent,
       MAX(o.ordered_at)                 AS last_order
FROM customers c
JOIN orders o ON o.customer_id = c.id
WHERE o.ordered_at >= now() - INTERVAL '90 days'
GROUP BY c.id, c.name
HAVING SUM(o.quantity * o.unit_price) > 10000
ORDER BY total_spent DESC
LIMIT 10;
