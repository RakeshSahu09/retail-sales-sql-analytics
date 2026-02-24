Quick-commerce-analytics:
End-to-end SQL analytics on 166K+ retail transactions — covering data cleaning, revenue analysis, regional performance, and operational insights using PostgreSQL.

# 🛒 Retail Sales SQL Analytics

## Project Overview
End-to-end SQL analytics project on a quick-commerce retail dataset 
(~166,000 transactions across 500 stores) analyzing revenue performance, 
regional efficiency, operational metrics, and category profitability.

## Dataset
| Table | Rows | Description |
|---|---|---|
| dim_store | 500 | Store details — region, city, type |
| fact_sales | 166,640 | Transactions — sales, delivery, ratings |

## Key Business Questions Answered
1. Which region drives the most revenue and why?
2. Do we follow the 80/20 Pareto rule across stores?
3. What is the operational chain of failure in delivery?
4. Which categories are most and least efficiently earning revenue?

## Key Findings
1. West region leads in total revenue due to store volume (not efficiency)
2. Network doesn't follow classic Pareto — 65.6% of stores drive 80% revenue
3. High delivery time → Low ratings → High cancellations (root cause chain)
4. Wallet payments have highest cancellation rate (low payment commitment)
5. Fruits & Vegetables carries heaviest discount burden due to perishability

## SQL Concepts Used
- DDL: ALTER TABLE, data type casting
- Data Cleaning: TRIM, LOWER, NULL handling
- Aggregations: SUM, AVG, COUNT with CASE WHEN
- Joins: INNER JOIN across fact and dimension tables
- CTEs: WITH clause for readable multi-step queries
- Window Functions: RANK, PARTITION BY, running totals

## Tools
PostgreSQL | pgAdmin 4
