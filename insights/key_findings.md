# 📊 Key Findings — Retail Sales SQL Analytics

## 1. Revenue & Sales
- West region leads in total revenue (₹X Cr) due to highest store count, 
  not individual store efficiency
- Revenue per store is more evenly distributed across South and North regions
- July, August, September show lower revenue due to data volume limitations, 
  not a business downturn

## 2. Store Performance
- Dataset has 500 stores across 4 regions
- Network does NOT follow classic 80/20 Pareto rule — 65.6% of stores 
  drive 80% of revenue, indicating healthy distribution
- East region shows concentration in Kolkata, with QuickCart Kolkata 
  contributing ~6% of entire East region revenue

## 3. Operational Efficiency
- Average delivery time is ~93 minutes across all regions
- Identified operational chain of failure: 
  High Delivery Time → Low Ratings → High Cancellations
- Wallet payments have the highest cancellation rate (~6.1%) — 
  likely due to low payment commitment when using promotional credits
- COD has the lowest cancellation rate

## 4. Category & Brand Analysis
- Grocery leads in total revenue (₹3.75 Cr) with relatively lower discounting
- Fruits & Vegetables carries the highest discount burden (9.23%) 
  due to perishability — unsold stock spoils, forcing aggressive discounting
- Personal Care ranks 2nd in revenue with consistent avg order value

## 5. Data Quality Issues Found & Fixed
- All columns imported as TEXT — fixed using ALTER TABLE with CAST
- Payment mode had inconsistent naming (Wallet, wallet, wallet__, WALLET) 
  — fixed using TRIM and LOWER functions
- NULL dates present in dataset — filtered in all analytical queries
- Synthetic dataset shows uniform ratings (3.64) and delivery times 
  across all regions — flagged as data limitation

## 6. Limitations
- Synthetic dataset limits real-world applicability of operational metrics
- Customer ID and Product ID columns are entirely NULL — 
  prevented customer-level and product-level analysis
- No cost/margin data available — profitability analysis not possible