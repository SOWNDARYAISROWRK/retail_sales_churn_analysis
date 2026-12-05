# Retail Sales & Customer Churn Analysis

An end-to-end analysis of an online retailer's transactions: clean the data in SQL, find customers who stopped buying, and present the findings in a Power BI dashboard.

## Business question
Which customers stopped buying, how much revenue is at risk, and what do churned customers have in common?

## Dataset
Online Retail II (2009-2011), Kaggle. Each row is one product on one invoice: invoice, stock code, description, quantity, date, price, customer ID, country.

## Tools
MySQL 8 (MySQL Workbench) | SQL (CTEs, window functions, CASE, aggregations) | Power BI (Power Query, DAX) | Excel (first look at the data) | Git and GitHub

## Method
1. **Load** the raw CSV into MySQL (`sql/01_create_table.sql`).
2. **Clean** (`sql/02_clean_data.sql`): removed rows with no customer ID, cancelled invoices (start with C), zero or negative quantity or price, and duplicates; added `revenue = quantity x price`.
3. **Customer table** (`sql/03_customer_churn.sql`): one row per customer with first and last purchase, number of orders and total revenue.
4. **Churn definition:** a customer is *Churned* if their last purchase was more than 90 days before the last date in the data; otherwise *Active*.
5. **Analysis** (`sql/04_analysis_queries.sql`): monthly revenue, monthly churn rate, churn by order count and by country.
6. **Dashboard** (`powerbi/powerbi_steps.md`): 3 pages - Overview, Customers, Regions.

## Key findings
> Fill these in after running the project. Use only numbers from your own results.
- Raw rows: ___ | Clean rows: ___ | Customers: ___
- Overall churn rate: ___%
- Customers with only 1 order churn at ___% vs ___% for customers with 4+ orders
- Highest-revenue country: ___ | Highest churn country: ___
- Revenue trend: ___

## Dashboard
![Overview](images/page1_overview.png)

## How to run
1. Download the dataset into `data/`.
2. Run the SQL files in `sql/` in order (01 to 04) in MySQL Workbench.
3. Open Power BI and follow `powerbi/powerbi_steps.md`.

## Limitations
- The 90-day rule is an assumption; a different cut-off changes the churn rate.
- Rows with no customer ID were removed, so those sales are not in the analysis.
- The last months of the data may look worse because there is no later data to show customers returning.
