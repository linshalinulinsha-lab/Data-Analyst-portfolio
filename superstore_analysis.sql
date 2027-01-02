-- Superstore Sales Analysis (SQL)
-- Data: superstore.csv, imported as a table named superstore

-- 1. Overall sales, profit and profit margin
SELECT ROUND(SUM(sales),2) AS total_sales, ROUND(SUM(profit),2) AS total_profit,
       ROUND(100.0*SUM(profit)/SUM(sales),2) AS margin_pct
FROM superstore;

-- 2. Sales and profit by region
SELECT region, ROUND(SUM(sales),0) AS sales, ROUND(SUM(profit),0) AS profit
FROM superstore GROUP BY region ORDER BY sales DESC;

-- 3. Loss-making sub-categories
SELECT sub_category, ROUND(SUM(profit),0) AS profit
FROM superstore GROUP BY sub_category HAVING SUM(profit) < 0 ORDER BY profit;

-- 4. Profit by discount level
SELECT CASE WHEN discount = 0 THEN 'No discount'
            WHEN discount <= 0.2 THEN 'Up to 20%'
            ELSE 'Above 20%' END AS discount_band,
       COUNT(*) AS order_lines, ROUND(SUM(profit),0) AS profit
FROM superstore
GROUP BY CASE WHEN discount = 0 THEN 'No discount'
              WHEN discount <= 0.2 THEN 'Up to 20%'
              ELSE 'Above 20%' END
ORDER BY profit DESC;
