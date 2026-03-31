# Northwind Traders SQL Analysis

Data Source: [Kaggle — Northwind Database](https://www.kaggle.com/datasets/cleveranjosqlik/northwind-database)

Tools: SQL (SQLite)

Author: Courtney Reed  

GitHub: [reedc02](https://github.com/reedc02) 

---------------------------------------------


## Overview
SQL analysis of the Northwind Traders sample database to evaluate sales performance, customer behavior, employee activity, and operational reliability. This project simulates ad-hoc reporting by combining multi-table JOIN queries, aggregations, date functions, and audit-style queries to note any trends, inefficiencies, and compliance risks across 830 orders (July 1996-May 1998).

## Big Question
How is Northwind Traders performing across revenue, customers, employees, and fulfillment? Are there any compliance or operational red flags to note?

---------------------------------------------


## Queries 

Query 1: Total Revenue by Country 
Question: Which countries generate the most revenue? (Revenue = unit_price * quantity * (1 - discount))

Query 2: Top 10 Customers by Revenue
Question: Which customers drive the most revenue?

Query 3: Revenue and Order Volume by Employee 
Question: Which employees are handling the most orders and creating the most revenue?

Query 4: Monthly Revenue Trend 
Question: How does revenue trend by month over the 1996-1998 period?

Query 5: Late Shipments
Question: Which orders shipped after their required date?

Query 6: High Discount Audit
Question: Which order line items carried discounts above 20%?

Query 7: Unshipped Orders 
Question: Which orders have no shipped date recorded?

---------------------------------------------

## Key Findings

- Query 1 (Revenue): USA and Germany generate the highest total revenue ($245,585 and $230,285, respectively), accounting for
  about 20-22% of all sales. The top five countries (USA, Germany, Austria, Brazil, France) contribute over 55% of total 
  revenue. This shows geographic concentration in a small number of markets.

- Query 2 (Customers): The top three customers (QUICK ($110,277), ERNSH ($104,875), and SAVEA ($104,362)) account for 
  almost 1/3 of total revenue. Average order line values range from $657-$1,282. This shows significant variation in purchase
  size. The top 10 customers account for about 50% of total revenue.

- Query 3 (Employee Performance Variability): Employee revenue performance varies significantly. The top-performing employee
  (Employee 4, $232,891 across 156 orders) generates over 3x the revenue of the lowest-performing employee (Employee 5,
   $68,792 across 42 orders). This suggests an uneven distribution of workload/sales impact across the team. 

- Query 4 (Monthly Revenue Trend): Monthly revenue shows clear growth from about $28k in 1996 to a peak of $123.8k in 1998. 
  Monthly revenue drops to $18,334 in May 1998,suggesting possible seasonal variation (or incomplete data due to synthetic 
  nature of the dataset).

- Query 5 (Late Shipments): Multiple orders were shipped after their required delivery date, with delays ranging from 1 to 
  23 days(max delay was Order 10777, 23 days late). This indicates potential fulfillment delays/service-level risks.

- Query 6 (High Discount Usage): Multiple order line items had discounts of 25% (the dataset maximum), often repeated across
  key customers and products. This may impact margins; may warrant review for pricing consistency and approval controls.

- Query 7 (Missing Shipments): 21 orders have no recorded ship date, suggesting potential data quality issues or incomplete 
  fulfillment tracking. This is particularly true for orders in April-May 1998.

---------------------------------------------

## How to Run

1. Clone or download the repo
2. Open [DB Browser for SQLite](https://sqlitebrowser.org/)
3. Create a new database and import both CSVs from the `data/` folder as tables 
4. Open the **Execute SQL** tab and run queries from `sql/northwind_queries.sql`
