-- STEP 4: One row per customer
CREATE TABLE customer_summary AS
SELECT customer_id,
       MAX(country)                 AS country,
       MIN(invoice_date)            AS first_purchase,
       MAX(invoice_date)            AS last_purchase,
       COUNT(DISTINCT invoice)      AS total_orders,
       SUM(revenue)                 AS total_revenue
FROM retail_clean
GROUP BY customer_id;

-- STEP 5: Churn rule = last purchase is more than 90 days before the last date in the data
CREATE TABLE customer_churn AS
SELECT *,
  CASE
    WHEN last_purchase < DATE_SUB((SELECT MAX(invoice_date) FROM retail_clean), INTERVAL 90 DAY)
    THEN 'Churned' ELSE 'Active'
  END AS status
FROM customer_summary;

-- Overall churn rate
SELECT status,
       COUNT(*) AS customers,
       ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 1) AS percent
FROM customer_churn
GROUP BY status;
