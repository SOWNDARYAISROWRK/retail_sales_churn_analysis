-- STEP 2: Data quality checks (note these numbers for your README)
SELECT COUNT(*) AS missing_customer FROM online_retail
WHERE customer_id IS NULL OR customer_id = '';
SELECT COUNT(*) AS negative_quantity FROM online_retail WHERE quantity < 0;
SELECT COUNT(*) AS cancelled_invoices FROM online_retail WHERE invoice LIKE 'C%';

-- STEP 3: Build the clean table (the raw table is never edited)
CREATE TABLE retail_clean AS
SELECT DISTINCT                       -- DISTINCT removes duplicate rows
  invoice, stock_code, description, quantity,
  invoice_date, price, customer_id, country,
  quantity * price AS revenue
FROM online_retail
WHERE customer_id IS NOT NULL
  AND customer_id <> ''
  AND invoice NOT LIKE 'C%'           -- remove cancellations
  AND quantity > 0
  AND price > 0;

SELECT COUNT(*) AS clean_rows FROM retail_clean;
SELECT MIN(invoice_date) AS first_date, MAX(invoice_date) AS last_date FROM retail_clean;
