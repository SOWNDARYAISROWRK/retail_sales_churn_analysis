-- STEP 6: Monthly revenue trend
SELECT DATE_FORMAT(invoice_date, '%Y-%m') AS month,
       ROUND(SUM(revenue), 2)             AS monthly_revenue,
       COUNT(DISTINCT customer_id)        AS active_customers
FROM retail_clean
GROUP BY month
ORDER BY month;

-- STEP 7: Monthly churn rate (customers whose LAST purchase was in that month / customers active that month)
-- Note: the final months look high because there is no later data to show they came back.
WITH monthly_active AS (
  SELECT DATE_FORMAT(invoice_date, '%Y-%m') AS m, COUNT(DISTINCT customer_id) AS active
  FROM retail_clean GROUP BY m
),
last_month AS (
  SELECT DATE_FORMAT(last_purchase, '%Y-%m') AS m, COUNT(*) AS lost
  FROM customer_summary GROUP BY m
)
SELECT a.m AS month, a.active, COALESCE(l.lost, 0) AS lost_customers,
       ROUND(COALESCE(l.lost, 0) * 100.0 / a.active, 1) AS monthly_churn_pct
FROM monthly_active a LEFT JOIN last_month l ON a.m = l.m
ORDER BY a.m;

-- STEP 8: Churn drivers - how do churned and active customers differ?
SELECT status,
       COUNT(*)                        AS customers,
       ROUND(AVG(total_orders), 1)     AS avg_orders,
       ROUND(AVG(total_revenue), 2)    AS avg_revenue
FROM customer_churn
GROUP BY status;

-- Churn by number of orders (customers who bought only once vs repeat buyers)
SELECT CASE WHEN total_orders = 1 THEN '1 order'
            WHEN total_orders BETWEEN 2 AND 3 THEN '2-3 orders'
            ELSE '4+ orders' END AS order_group,
       COUNT(*) AS customers,
       ROUND(SUM(status = 'Churned') * 100.0 / COUNT(*), 1) AS churn_pct
FROM customer_churn
GROUP BY order_group;

-- Revenue and churn by country (top 10 by revenue)
SELECT country,
       COUNT(*)                                             AS customers,
       ROUND(SUM(total_revenue), 2)                         AS revenue,
       ROUND(SUM(status = 'Churned') * 100.0 / COUNT(*), 1) AS churn_pct
FROM customer_churn
GROUP BY country
ORDER BY revenue DESC
LIMIT 10;

-- Top 10 customers by revenue
SELECT customer_id, country, total_orders, ROUND(total_revenue, 2) AS total_revenue, status
FROM customer_churn
ORDER BY total_revenue DESC
LIMIT 10;
