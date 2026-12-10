SELECT 
    SUBSTRING(order_date, 1, 4) AS Order_Year,
    SUBSTRING(order_date, 6, 2) AS Order_Month,
    SUM(sales) AS Total_Sales
FROM Dataset
GROUP BY SUBSTRING(order_date, 1, 4), SUBSTRING(order_date, 6, 2)
ORDER BY Order_Year, Order_Month;
SELECT market, SUM(sales) AS Total_Revenue
FROM Dataset
GROUP BY market
ORDER BY Total_Revenue DESC;
SELECT sub_category, SUM(sales) AS Total_Sales
FROM Dataset
GROUP BY sub_category
ORDER BY Total_Sales DESC;
SELECT ship_mode, COUNT(*) AS Usage_Count
FROM Dataset
GROUP BY ship_mode
ORDER BY Usage_Count DESC;
/* ==========================================================
   PROJECT: E-Commerce Data Analytics Internship
   LEVEL 2: DATA ANALYSIS (SQL)
   TASK 3: BUSINESS INSIGHTS SUMMARY
   ==========================================================

   1. Highest Revenue Market:
      - The APAC market generates the highest total revenue among all operating markets.

   2. Most Used Ship Mode:
      - 'Standard Class' is the most frequently used shipping method across customer orders.

   3. Most Profitable Products & Categories:
      - Technology products (such as advanced copiers and smartphones) lead in total profit generation.
      - Office supplies experience a higher volume of transactions, while Technology yields higher unit revenue.

   ========================================================== */