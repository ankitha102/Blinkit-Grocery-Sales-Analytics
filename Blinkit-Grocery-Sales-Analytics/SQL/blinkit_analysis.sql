USE blinkit_db;
SHOW TABLES;
SELECT * FROM blinkit_data LIMIT 10;
DESCRIBE blinkit_data;
SELECT COUNT(*) AS total_records
FROM blinkit_data;
SELECT
    SUM(Item_Weight IS NULL) AS missing_item_weight,
    SUM(Outlet_Size IS NULL) AS missing_outlet_size
FROM blinkit_data;
#total sales
SELECT ROUND(SUM(Item_Outlet_Sales),2) AS Total_Sales
FROM blinkit_data;
#Average Sales
SELECT ROUND(AVG(Item_Outlet_Sales),2) AS Average_Sales
FROM blinkit_data;
#Maximum Sales
SELECT MAX(Item_Outlet_Sales) AS Highest_Sale
FROM blinkit_data;
#Minimum Sales
SELECT MIN(Item_Outlet_Sales) AS Lowest_Sale
FROM blinkit_data;

#Sales by Item Fat Content
SELECT
    Item_Fat_Content,
    ROUND(SUM(Item_Outlet_Sales),2) AS Total_Sales
FROM blinkit_data
GROUP BY Item_Fat_Content
ORDER BY Total_Sales DESC;

#Sales by Item Type
SELECT
    Item_Type,
    ROUND(SUM(Item_Outlet_Sales),2) AS Total_Sales
FROM blinkit_data
GROUP BY Item_Type
ORDER BY Total_Sales DESC;

#Sales by Outlet Size
SELECT
    Outlet_Size,
    ROUND(SUM(Item_Outlet_Sales),2) AS Total_Sales
FROM blinkit_data
GROUP BY Outlet_Size
ORDER BY Total_Sales DESC;

#Sales by Outlet Location
SELECT
    Outlet_Location_Type,
    ROUND(SUM(Item_Outlet_Sales),2) AS Total_Sales
FROM blinkit_data
GROUP BY Outlet_Location_Type
ORDER BY Total_Sales DESC;

#Sales by Outlet Type
SELECT
    Outlet_Type,
    ROUND(SUM(Item_Outlet_Sales),2) AS Total_Sales
FROM blinkit_data
GROUP BY Outlet_Type
ORDER BY Total_Sales DESC;

#Number of Items by Item Type
SELECT
    Item_Type,
    COUNT(*) AS Total_Items
FROM blinkit_data
GROUP BY Item_Type
ORDER BY Total_Items DESC;

#Average Sales by Outlet Type
SELECT
    Outlet_Type,
    ROUND(AVG(Item_Outlet_Sales),2) AS Avg_Sales
FROM blinkit_data
GROUP BY Outlet_Type
ORDER BY Avg_Sales DESC;

#Average MRP by Item Type
SELECT
    Item_Type,
    ROUND(AVG(Item_MRP),2) AS Avg_MRP
FROM blinkit_data
GROUP BY Item_Type
ORDER BY Avg_MRP DESC;

#Top 10 Highest Selling Products
SELECT
    Item_Identifier,
    Item_Type,
    Item_Outlet_Sales
FROM blinkit_data
ORDER BY Item_Outlet_Sales DESC
LIMIT 10;

#Outlet-wise Number of Products
SELECT
    Outlet_Identifier,
    COUNT(*) AS Total_Items
FROM blinkit_data
GROUP BY Outlet_Identifier
ORDER BY Total_Items DESC;