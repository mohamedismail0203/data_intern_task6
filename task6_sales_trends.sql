SELECT 
    strftime('%Y-%m', Order_Date) AS year_month,
    COUNT(DISTINCT Order_ID) AS order_volume,
    SUM(Quantity) AS total_items_sold,
    ROUND(SUM(Total_Amount), 2) AS monthly_revenue
FROM orders
GROUP BY year_month
ORDER BY year_month ASC;


SELECT 
    strftime('%Y-%m', Order_Date) AS year_month,
    ROUND(SUM(Total_Amount), 2) AS total_revenue
FROM orders
GROUP BY year_month
ORDER BY total_revenue DESC
LIMIT 3;