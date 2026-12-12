# Olist E-commerce Analysis (SQL)

![Dashboard](images/dashboard.png)

## Project Goal
Olist is a Brazilian online marketplace. In this project, I use SQL to answer 6 business questions about sales, products, delivery, customers and payments.

## Dataset
- Name: Brazilian E-Commerce Public Dataset by Olist (download it from Kaggle)
- About 99,000 orders from Sep 2016 to Oct 2018
- 9 tables: orders, order items, customers, payments, reviews, products, sellers, geolocation, category names

## Tools
- SQLite (DB Browser for SQLite) for SQL
- Excel for charts and a PivotTable
- Power BI for a one-page dashboard

## Notes on the data
- Most questions use only **delivered** orders, so cancelled orders do not change the money numbers.
- Revenue means the item price only (delivery cost is not included).
- Data before Jan 2017 and after Aug 2018 is very small, so I focus on Jan 2017 to Aug 2018.

## Business Questions and Findings

### Q1. How do revenue and orders change each month?
Revenue grew from 112K in January 2017 to a peak of 988K in November 2017, likely due to Black Friday. After January 2018, growth became flat, with monthly revenue staying between 826K and 978K.
File: `01_monthly_revenue.sql`

### Q2. Which product categories earn the most?
Health & beauty was the top category by revenue (1.23M), followed by watches & gifts (1.17M) and bed, bath & table (1.02M). Bed, bath & table had the most orders (9,272) but lower revenue, because its items are cheaper. Watches & gifts earned almost as much as health & beauty with about 37% fewer orders, because each order is worth more (about 212 per order).
File: `02_top_categories.sql`

![Top categories](images/top_categories.png)

### Q3. Are deliveries late, and does it hurt review scores?
About 8% of delivered orders arrived after the promised date. These late orders had an average review score of 2.57, compared to 4.29 for on-time orders, a gap of about 1.7 stars. Late delivery is strongly linked to unhappy customers.
File: `03_delivery_delays.sql`

### Q4. Which states bring the most customers and revenue?
São Paulo (SP) is the biggest state, with 39,156 customers and 5.07M revenue, about 38% of the total. Together, SP, RJ and MG bring about 63% of revenue, and the top 10 states bring about 88%. Customers in RJ and MG spend a little more per order than customers in SP.
File: `04_state_revenue.sql`

### Q5. Which payment types are used the most?
Credit card was the most used payment type, with about 77% of orders and about 78% of total money paid (12.5M). Boleto was second with about 18% of the money. Vouchers had a low average payment (65.70) compared to credit cards (163.32). Note: one order can use more than one payment type.
File: `05_payment_types.sql`

### Q6. How many customers order more than once?
Only 3.0% of customers (2,801 out of 93,358) placed more than one order. Almost all sales came from new customers, not returning ones.
File: `06_repeat_customers.sql`

## Ideas for the Business
1. **Fix late deliveries.** Late orders get much lower reviews. Set more realistic delivery dates or improve delivery speed.
2. **Bring customers back.** Only 3% order again. Try coupons, follow-up emails or loyalty points.
3. **Prepare for peak months.** Sales jump in November. Plan stock and delivery in advance.
4. **Grow outside the south-east.** A few states bring most of the money, so other states are a chance to grow.

## Dashboard
The Power BI dashboard (`olist_dashboard.pbix`) shows 4 charts: monthly revenue, top 10 categories, late vs on-time review scores, and top 10 states.

## Skills Used
- SQL: JOIN, GROUP BY, CASE WHEN, CTE (WITH), window function (LAG), date functions (strftime), SUM, COUNT, AVG
- Excel: charts, PivotTable, PivotChart
- Power BI: line, bar and column charts, report layout

## Folder Structure
```
olist-project/
├── olist.db
├── 01_monthly_revenue.sql
├── 02_top_categories.sql
├── 03_delivery_delays.sql
├── 04_state_revenue.sql
├── 05_payment_types.sql
├── 06_repeat_customers.sql
├── olist_charts.xlsx
├── olist_dashboard.pbix
├── images/         (dashboard and chart pictures)
├── results/        (CSV files of the query results)
└── README.md
```

## Next Steps
- Make a second version of the dashboard from the original Olist tables, so the charts filter each other
