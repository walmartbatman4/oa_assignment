.headers on
.mode csv
.output final.csv

SELECT
  u.user_id,
  u.first_name,
  u.last_name,
  u.email,
  u.signup_date,
  u.country,
  o.order_id,
  o.order_date,
  o.status AS order_status,
  o.total_usd,
  o.payment_method,
  o.shipping_country,
  oi.product_id,
  p.name AS product_name,
  p.category AS product_category,
  oi.quantity,
  oi.item_price_usd,
  (oi.quantity * oi.item_price_usd) AS line_total_usd
FROM users u
JOIN orders o ON o.user_id = u.user_id
JOIN order_items oi ON oi.order_id = o.order_id
JOIN products p ON p.product_id = oi.product_id
ORDER BY u.user_id, o.order_id, oi.product_id;

.output stdout

