select * from BlinkIT_Grocery_Data;
select COUNT(*) from BlinkIT_Grocery_Data


update BlinkIT_Grocery_Data
set Item_Fat_Content = 
case
when Item_Fat_Content in ('LF', 'low fat') Then 'Low Fat'
when Item_Fat_Content = 'reg' then 'Regular'
else Item_Fat_Content
end;

select DISTINCT(Item_Fat_Content) from BlinkIT_Grocery_Data;

select CAST(SUM(Sales) /1000000 AS decimal(10,2)) as Total_Sales_Milions
from BlinkIT_Grocery_Data;


SELECT TOP 5
    Item_Type,
    CAST(SUM(Sales)/1000 AS DECIMAL(10,2)) AS Total_Sales_Thousands,
    CAST(AVG(Sales) AS DECIMAL(10,1)) AS Avg_Sales,
    COUNT(*) AS No_Of_Items,
    CAST(AVG(Rating) AS DECIMAL(10,2)) AS Avg_Rating
FROM BlinkIT_Grocery_Data
GROUP BY Item_Type
ORDER BY Total_Sales_Thousands DESC;

SELECT 
    Outlet_Location_Type,
    ISNULL([Low Fat], 0) AS Low_Fat,
    ISNULL([Regular], 0) AS Regular
FROM
(
    SELECT 
        Outlet_Location_Type, 
        Item_Fat_Content,
        CAST(SUM(Sales) AS DECIMAL(10,2)) AS Total_Sales
    FROM BlinkIT_Grocery_Data
    GROUP BY Outlet_Location_Type, Item_Fat_Content
) AS SourceTable
PIVOT
(
    SUM(Total_Sales)
    FOR Item_Fat_Content IN ([Low Fat], [Regular])
) AS PivotTable
ORDER BY Outlet_Location_Type;


SELECT  TOP 5 
        Outlet_Establishment_Year,
        CAST(SUM(Sales)/1000 AS DECIMAL(10,2)) AS Total_Sales_Thousands,
        CAST(AVG(Sales) AS DECIMAL(10,1)) AS Avg_Sales,
        COUNT(*) AS No_Of_Items,
        CAST(AVG(Rating) AS DECIMAL(10,2)) AS Avg_Rating
FROM BlinkIT_Grocery_Data
GROUP BY Outlet_Establishment_Year 
ORDER BY Total_Sales_Thousands DESC;


SELECT 
    Outlet_Size,
    CAST(SUM(Sales) AS DECIMAL(10,2)) AS Total_Sales,
    CAST((SUM(Sales) * 100.0 / SUM(SUM(Sales)) OVER ()) AS DECIMAL(10,2)) AS Sales_Percentage
FROM BlinkIT_Grocery_Data
GROUP BY Outlet_Size
ORDER BY Total_Sales DESC;


SELECT 
        Outlet_Location_Type,
        CAST(SUM(Sales)/1000 AS DECIMAL(10,2)) AS Total_Sales_Thousands,
        CAST((SUM(Sales) * 100.0 / SUM(SUM(Sales)) OVER ()) AS DECIMAL(10,2)) AS Sales_Percentage,
        CAST(AVG(Sales) AS DECIMAL(10,1)) AS Avg_Sales,
        COUNT(*) AS No_Of_Items,
        CAST(AVG(Rating) AS DECIMAL(10,2)) AS Avg_Rating
FROM BlinkIT_Grocery_Data
GROUP BY Outlet_Location_Type
ORDER BY Total_Sales_Thousands DESC;