-- 月次売上ランキングと前月比
WITH monthly AS (
  SELECT product_id,
         DATE_TRUNC('month', ordered_at) AS month,
         SUM(quantity * unit_price)      AS revenue
  FROM orders
  GROUP BY product_id, DATE_TRUNC('month', ordered_at)
)
SELECT product_id,
       month,
       revenue,
       RANK() OVER (PARTITION BY month ORDER BY revenue DESC) AS rank_in_month,
       ROUND(100.0 * (revenue - LAG(revenue) OVER w) / NULLIF(LAG(revenue) OVER w, 0), 1) AS mom_pct
FROM monthly
WINDOW w AS (PARTITION BY product_id ORDER BY month)
ORDER BY month, rank_in_month;
