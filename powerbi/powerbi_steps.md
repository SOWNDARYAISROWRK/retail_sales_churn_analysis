# Power BI steps (3-page dashboard)

## Load the data
1. Open Power BI Desktop > Get data > MySQL database (or export the tables below to CSV and use Get data > Text/CSV).
2. Server: localhost, database: retail_db. Select: `customer_churn`, `retail_clean`.
3. Click **Transform data** (Power Query). Check data types: dates = Date/Time, revenue and price = Decimal, text columns = Text.
4. Remove any blank rows, then Close & Apply.

## Add a date table (needed for trends)
Modeling > New table:
```
DateTable = CALENDAR(MIN(retail_clean[invoice_date]), MAX(retail_clean[invoice_date]))
```
Then link `DateTable[Date]` to `retail_clean[invoice_date]` in Model view.

## DAX measures (Modeling > New measure)
```
Total Revenue = SUM(retail_clean[revenue])
Total Customers = DISTINCTCOUNT(customer_churn[customer_id])
Churned Customers = CALCULATE([Total Customers], customer_churn[status] = "Churned")
Churn Rate % = DIVIDE([Churned Customers], [Total Customers])
Avg Order Value = DIVIDE([Total Revenue], DISTINCTCOUNT(retail_clean[invoice]))
```

## Pages
- **Page 1 - Overview:** cards (Total Revenue, Total Customers, Churn Rate %, Avg Order Value); line chart of Total Revenue by month; slicer for country.
- **Page 2 - Customers:** donut chart Active vs Churned; column chart of churn by order group; table of top customers.
- **Page 3 - Regions:** bar chart of revenue by country; map or bar of Churn Rate % by country.

Save as `retail_churn_dashboard.pbix`. Take screenshots of all 3 pages and save them in `/images`.
