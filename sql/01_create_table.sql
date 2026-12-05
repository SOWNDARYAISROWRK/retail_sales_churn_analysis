-- STEP 1: Create database and raw table
CREATE DATABASE IF NOT EXISTS retail_db;
USE retail_db;

CREATE TABLE online_retail (
  invoice      VARCHAR(20),   -- bill number (starts with C if cancelled)
  stock_code   VARCHAR(20),   -- product code
  description  VARCHAR(255),  -- product name
  quantity     INT,           -- items bought
  invoice_date DATETIME,      -- purchase date and time
  price        DECIMAL(10,2), -- price of one item
  customer_id  VARCHAR(20),   -- customer tag (text, because it is a label)
  country      VARCHAR(60)
);

-- Load the CSV: MySQL Workbench > right-click table > Table Data Import Wizard.
-- Check the load:
SELECT COUNT(*) AS total_rows FROM online_retail;
SELECT * FROM online_retail LIMIT 10;
