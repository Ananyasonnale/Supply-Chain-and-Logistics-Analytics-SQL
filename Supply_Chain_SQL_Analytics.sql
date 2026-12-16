CREATE DATABASE supply_chain_db;

USE supply_chain_db;
USE supply_chain_db;

SHOW TABLES;

SELECT COUNT(*) AS total_records
FROM supply_chain_db.supply_chain_raw;

SELECT COUNT(*) AS total_records
FROM supply_chain_db.supply_chain_raw;

SHOW VARIABLES LIKE 'local_infile';

DESCRIBE supply_chain_db.supply_chain_raw;

CREATE TABLE supply_chain_db.supply_chain_full
LIKE supply_chain_db.supply_chain_raw;

LOAD DATA LOCAL INFILE
'D:/Supply_Chain_SQL_Analytics/DataCoSupplyChainDataset.csv'
INTO TABLE supply_chain_db.supply_chain_full
CHARACTER SET latin1
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SHOW WARNINGS LIMIT 20;

SELECT COUNT(*) AS total_records
FROM supply_chain_db.supply_chain_full;

SELECT COUNT(*) AS invalid_zipcodes
FROM supply_chain_db.supply_chain_full
WHERE `Customer Zipcode` = 0
   OR `Customer Zipcode` IS NULL;
   
   SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT `Order Item Id`) AS unique_items,
    COUNT(*) - COUNT(DISTINCT `Order Item Id`)
        AS duplicate_or_missing_ids
FROM supply_chain_db.supply_chain_full;

SELECT
    COUNT(*) - COUNT(`Order Id`) AS missing_order_ids,
    COUNT(*) - COUNT(`Customer Id`) AS missing_customers,
    COUNT(*) - COUNT(`Sales`) AS missing_sales,
    COUNT(*) - COUNT(`Benefit per order`) AS missing_profit,
    COUNT(*) - COUNT(`Delivery Status`) AS missing_delivery_status,
    COUNT(*) - COUNT(`Shipping Mode`) AS missing_shipping_mode
FROM supply_chain_db.supply_chain_full;


SELECT
    SUM(CASE WHEN TRIM(`Delivery Status`) = ''
        THEN 1 ELSE 0 END) AS blank_delivery_status,

    SUM(CASE WHEN TRIM(`Shipping Mode`) = ''
        THEN 1 ELSE 0 END) AS blank_shipping_mode,

    SUM(CASE WHEN `Days for shipping (real)` < 0
        THEN 1 ELSE 0 END) AS invalid_shipping_days,

    SUM(CASE WHEN `Days for shipment (scheduled)` < 0
        THEN 1 ELSE 0 END) AS invalid_scheduled_days,

    SUM(CASE WHEN Late_delivery_risk NOT IN (0, 1)
        OR Late_delivery_risk IS NULL
        THEN 1 ELSE 0 END) AS invalid_risk

FROM supply_chain_db.supply_chain_full;


CREATE TABLE supply_chain_db.supply_chain_clean AS
SELECT
    `Order Item Id` AS order_item_id,
    `Order Id` AS order_id,
    `Customer Id` AS customer_id,
    NULLIF(`Customer Zipcode`, 0) AS customer_zipcode,
    `Category Name` AS category_name,
    Sales AS sales,
    `Benefit per order` AS profit,
    `Days for shipping (real)` AS actual_shipping_days,
    `Days for shipment (scheduled)` AS scheduled_shipping_days,
    TRIM(`Delivery Status`) AS delivery_status,
    TRIM(`Shipping Mode`) AS shipping_mode,
    Late_delivery_risk AS late_delivery_risk,
    Market AS market,
    `Order Region` AS order_region,
    `Order Country` AS order_country,
    `Order Status` AS order_status
FROM supply_chain_db.supply_chain_full;


SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT order_item_id) AS unique_items,
    COUNT(*) - COUNT(customer_zipcode) AS missing_zipcodes
FROM supply_chain_db.supply_chain_clean;

-- Overall Business Performance

SELECT
    COUNT(*) AS total_order_items,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM supply_chain_db.supply_chain_clean;

-- Delivery Performance Analysis

SELECT
    delivery_status,
    COUNT(*) AS total_order_items,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*)
         FROM supply_chain_db.supply_chain_clean),
        2
    ) AS percentage
FROM supply_chain_db.supply_chain_clean
GROUP BY delivery_status
ORDER BY total_order_items DESC;

-- Shipping Mode Performance Analysis

SELECT
    shipping_mode,
    COUNT(*) AS total_order_items,
    SUM(late_delivery_risk) AS late_items,
    ROUND(AVG(actual_shipping_days), 2)
        AS avg_actual_days,
    ROUND(AVG(scheduled_shipping_days), 2)
        AS avg_scheduled_days,
    ROUND(AVG(late_delivery_risk) * 100, 2)
        AS late_delivery_percentage
FROM supply_chain_db.supply_chain_clean
WHERE delivery_status <> 'Shipping canceled'
GROUP BY shipping_mode
ORDER BY late_delivery_percentage DESC;

-- Regional Delivery Performance Analysis

SELECT
    order_region,
    COUNT(*) AS total_order_items,
    SUM(late_delivery_risk) AS late_items,
    ROUND(AVG(late_delivery_risk) * 100, 2)
        AS late_delivery_percentage,
    ROUND(AVG(actual_shipping_days), 2)
        AS avg_shipping_days
FROM supply_chain_db.supply_chain_clean
WHERE delivery_status <> 'Shipping canceled'
GROUP BY order_region
ORDER BY late_delivery_percentage DESC;

-- Average Shipping Delay Analysis

SELECT
    shipping_mode,
    COUNT(*) AS delayed_items,
    ROUND(AVG(
        actual_shipping_days - scheduled_shipping_days
    ), 2) AS avg_delay_days,
    MAX(
        actual_shipping_days - scheduled_shipping_days
    ) AS maximum_delay_days
FROM supply_chain_db.supply_chain_clean
WHERE actual_shipping_days > scheduled_shipping_days
    AND delivery_status <> 'Shipping canceled'
GROUP BY shipping_mode
ORDER BY avg_delay_days DESC;

-- Category-wise Profitability Analysis

SELECT
    category_name,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(profit) * 100.0 /
        NULLIF(SUM(sales), 0), 2
    ) AS profit_margin_percentage
FROM supply_chain_db.supply_chain_clean
GROUP BY category_name
ORDER BY total_profit DESC
LIMIT 10;

-- Market Profitability Ranking

WITH market_performance AS (
    SELECT
        market,
        COUNT(DISTINCT order_id) AS total_orders,
        ROUND(SUM(sales), 2) AS total_sales,
        ROUND(SUM(profit), 2) AS total_profit
    FROM supply_chain_db.supply_chain_clean
    GROUP BY market
)

SELECT
    market,
    total_orders,
    total_sales,
    total_profit,
    DENSE_RANK() OVER (
        ORDER BY total_profit DESC
    ) AS profit_rank
FROM market_performance
ORDER BY profit_rank;

-- Financial Performance by Delivery Status

SELECT
    delivery_status,
    COUNT(*) AS total_order_items,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(AVG(profit), 2) AS avg_profit_per_item,
    ROUND(
        SUM(profit) * 100.0 /
        NULLIF(SUM(sales), 0), 2
    ) AS profit_margin_percentage
FROM supply_chain_db.supply_chain_clean
GROUP BY delivery_status
ORDER BY total_profit DESC;