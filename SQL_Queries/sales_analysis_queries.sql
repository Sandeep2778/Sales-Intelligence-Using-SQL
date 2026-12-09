Customer and Sales Data Analysis Using Queries

1. View All Sales Records

SELECT *
FROM RETAIL_SALES;

2. Calculate Total Number of Orders

SELECT COUNT(*) AS TOTAL_ORDERS
FROM RETAIL_SALES;

3. Calculate Total Revenue

SELECT SUM(SALES) AS TOTAL_REVENUE
FROM RETAIL_SALES;

4. Calculate Total Profit

SELECT SUM(PROFIT) AS TOTAL_PROFIT
FROM RETAIL_SALES;

5. Identify Unique Product Categories

SELECT DISTINCT CATEGORY
FROM RETAIL_SALES;


6. Calculate Total Unique Customers

SELECT COUNT(DISTINCT CUSTOMER_ID) AS TOTAL_CUSTOMERS
FROM RETAIL_SALES;

7. Sort Sales from Highest to Lowest

SELECT *
FROM RETAIL_SALES
ORDER BY SALES DESC;


8. Filter Electronics Category Records

SELECT *
FROM RETAIL_SALES
WHERE CATEGORY = 'Electronics';


9. Identify Orders with Sales Greater Than 50,000

SELECT *
FROM RETAIL_SALES
WHERE SALES > 50000;


11. Analyze Electronics Sales by Region

Filter Electronics Category
Group Sales by Region
Display Regions with Sales Above 50,000
Sort Results by Highest Revenue

SELECT
    REGION,
    SUM(SALES) AS TOTAL_SALES
FROM RETAIL_SALES
WHERE CATEGORY = 'Electronics'
GROUP BY REGION
HAVING SUM(SALES) > 50000
ORDER BY TOTAL_SALES DESC;


12. INNER JOIN
Combine Matching Records from Sales and Customers Tables

SELECT
    r.order_id,
    r.customer_name,
    c.city,
    c.customer_segment,
    r.sales
FROM retail_sales r
INNER JOIN customers c
ON r.customer_id = c.customer_id;


13. LEFT JOIN
Display All Customers and Their Matching Orders

SELECT
    c.customer_name,
    c.city,
    r.order_id,
    r.sales
FROM customers c
LEFT JOIN retail_sales r
ON c.customer_id = r.customer_id;


14. RIGHT JOIN
Display All Customer Records from the Right Table

SELECT
    r.order_id,
    c.customer_name,
    c.city,
    r.sales
FROM retail_sales r
RIGHT JOIN customers c
ON r.customer_id = c.customer_id;


15. Category-wise Total Sales aur Profit

sql
SELECT
    CATEGORY,
    SUM(SALES)  AS TOTAL_SALES,
    SUM(PROFIT) AS TOTAL_PROFIT
FROM RETAIL_SALES
GROUP BY CATEGORY
ORDER BY TOTAL_SALES DESC;

16. Average, Maximum aur Minimum Sales Value

sql
SELECT
    AVG(SALES) AS AVG_SALES,
    MAX(SALES) AS MAX_SALES,
    MIN(SALES) AS MIN_SALES
FROM RETAIL_SALES;

17. Region-wise Profit Margin (%)

sql
SELECT
    REGION,
    SUM(SALES)  AS TOTAL_SALES,
    SUM(PROFIT) AS TOTAL_PROFIT,
    ROUND(100.0 * SUM(PROFIT) / SUM(SALES), 2) AS PROFIT_MARGIN_PCT
FROM RETAIL_SALES
GROUP BY REGION
ORDER BY PROFIT_MARGIN_PCT DESC;
Filtering aur CASE

18. Loss Making Orders (Negative Profit)

sql
SELECT ORDER_ID, CATEGORY, REGION, SALES, PROFIT
FROM RETAIL_SALES
WHERE PROFIT < 0
ORDER BY PROFIT ASC;

19. Orders ko Sales ke hisaab se High / Medium / Low mein baantna

sql
SELECT
    ORDER_ID,
    SALES,
    CASE
        WHEN SALES >= 50000 THEN 'High'
        WHEN SALES >= 10000 THEN 'Medium'
        ELSE 'Low'
    END AS SALES_BUCKET
FROM RETAIL_SALES;
Subquery aur JOIN

20. Un Orders ko dhundo jinki Sales average se zyada hai (Subquery)

sql
SELECT ORDER_ID, CATEGORY, SALES
FROM RETAIL_SALES
WHERE SALES > (SELECT AVG(SALES) FROM RETAIL_SALES)
ORDER BY SALES DESC;

21. Customer Segment-wise Total Revenue (JOIN + GROUP BY)

sql
SELECT
    c.customer_segment,
    COUNT(DISTINCT r.customer_id) AS TOTAL_CUSTOMERS,
    SUM(r.sales)                  AS TOTAL_REVENUE
FROM retail_sales r
INNER JOIN customers c
    ON r.customer_id = c.customer_id
GROUP BY c.customer_segment
ORDER BY TOTAL_REVENUE DESC;
CTE aur Window Functions

22. Top 5 Customers by Revenue (CTE)

sql
WITH customer_revenue AS (
    SELECT CUSTOMER_ID, SUM(SALES) AS TOTAL_SPENT
    FROM RETAIL_SALES
    GROUP BY CUSTOMER_ID
)
SELECT *
FROM customer_revenue
ORDER BY TOTAL_SPENT DESC
LIMIT 5;   -- SQL Server mein: SELECT TOP 5 ...

23. Har Region mein Top 3 Orders (CTE + Window Function)

sql
WITH ranked_orders AS (
    SELECT
        REGION, ORDER_ID, SALES,
        DENSE_RANK() OVER (PARTITION BY REGION ORDER BY SALES DESC) AS RNK
    FROM RETAIL_SALES
)
SELECT *
FROM ranked_orders
WHERE RNK <= 3;

24. Month-wise Sales aur Previous Month se Growth (LAG)

sql
WITH monthly AS (
    SELECT
        DATE_FORMAT(ORDER_DATE, '%Y-%m') AS ORDER_MONTH,
        SUM(SALES) AS MONTHLY_SALES
    FROM RETAIL_SALES
    GROUP BY DATE_FORMAT(ORDER_DATE, '%Y-%m')
)
SELECT
    ORDER_MONTH,
    MONTHLY_SALES,
    LAG(MONTHLY_SALES) OVER (ORDER BY ORDER_MONTH) AS PREV_MONTH_SALES,
    ROUND(100.0 * (MONTHLY_SALES - LAG(MONTHLY_SALES) OVER (ORDER BY ORDER_MONTH))
          / LAG(MONTHLY_SALES) OVER (ORDER BY ORDER_MONTH), 2) AS GROWTH_PCT
FROM monthly;


