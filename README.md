# Supply Chain and Logistics Analytics Using SQL

## Project Overview

This project analyzes supply chain and logistics operations using MySQL to identify delivery delays, shipping inefficiencies, regional performance, sales trends and profitability.

## Tools and Technologies

- MySQL
- MySQL Workbench
- Kaggle – DataCo Supply Chain Dataset
- GitHub

## Dataset Overview

- Total records: 180,519
- Original columns: 53
- Unique orders: 65,752
- Unique customers: 20,652

## Project Objectives

- Evaluate overall business performance.
- Analyze shipping and delivery efficiency.
- Identify regions with high delivery delays.
- Compare shipping modes.
- Analyze product category profitability.
- Rank global markets based on profit.
- Evaluate profitability across delivery statuses.

## Data Cleaning and Preparation

- Imported the complete CSV dataset into MySQL.
- Validated record counts.
- Checked duplicate and missing values.
- Identified three invalid or missing customer ZIP codes.
- Converted invalid ZIP code values to NULL.
- Standardized column names.
- Created a separate cleaned table for analysis.

## SQL Concepts Used

- CREATE TABLE
- LOAD DATA LOCAL INFILE
- SELECT and WHERE
- GROUP BY and ORDER BY
- Aggregate functions
- CASE WHEN
- DISTINCT
- Subqueries
- Common Table Expressions (CTEs)
- Window functions
- DENSE_RANK()
- NULLIF() and TRIM()

## Key Performance Indicators

| Metric | Result |
|---|---:|
| Total Order Items | 180,519 |
| Total Orders | 65,752 |
| Total Customers | 20,652 |
| Total Recorded Sales | 36,784,735.01 |
| Total Recorded Profit | 3,966,902.97 |
| Late Delivery Items | 98,977 |
| Late Delivery Percentage | 54.83% |

## Key Business Insights

- First Class recorded a 100% late delivery rate among non-canceled items.
- Second Class recorded a 79.83% late delivery rate.
- Standard Class had the lowest late delivery rate at 39.77%.
- Central Africa recorded the highest regional late delivery rate at 60.15%.
- Second Class recorded the highest average delay of 2.50 days among delayed items.
- Fishing was the most profitable product category.
- Europe ranked first in overall recorded market profitability.

## Business Recommendations

- Investigate First Class shipping delays.
- Review Second Class shipping schedules.
- Improve logistics performance in high-delay regions.
- Monitor delivery performance regularly.
- Prioritize profitable product categories.

## Analysis Limitations

Delivery metrics are primarily calculated at the order-item level. Canceled shipments are excluded from shipping-mode and regional delay comparisons. Recorded sales and profit totals include canceled records and should not be interpreted as confirmed realized revenue.

## Conclusion

This project demonstrates practical SQL skills in data importing, data cleaning, exploratory data analysis, KPI calculation, business problem-solving and advanced SQL techniques.

## Author

Ananya Sonnale

Aspiring Data Analyst

---

## SQL Analysis Results

### 1. Overall Business Performance

![Business Performance](01_Business_Performance.png)

### 2. Delivery Status Analysis

![Delivery Status](02_Delivery_Status.png)

### 3. Shipping Mode Analysis

![Shipping Mode Analysis](03_Shipping_Mode_Analysis.png)

### 4. Regional Delivery Performance

![Regional Delivery Part 1](04_Regional_Delivery_Part1.png)

![Regional Delivery Part 2](05_Regional_Delivery_Part2.png)

### 5. Shipping Delay Analysis

![Shipping Delays](06_Shipping_Delays.png)

### 6. Product Category Profitability

![Category Profitability](07_Category_Profitability.png)

### 7. Global Market Ranking

![Market Ranking](08_Market_Ranking.png)

### 8. Delivery Profitability Analysis

![Delivery Profitability](09_Delivery_Profitability.png)



