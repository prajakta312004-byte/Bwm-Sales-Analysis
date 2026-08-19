CREATE TABLE BMW_Sales (
    Model VARCHAR(50),
    Year INT,
    Region VARCHAR(50),
    Color VARCHAR(30),
    Fuel_Type VARCHAR(30),
    Transmission VARCHAR(20),
    Engine_Size_L FLOAT,
    Mileage_KM INT,
    Price_USD INT,
    Sales_Volume INT,
    Sales_Classification VARCHAR(20)
);
-- Q1. Find the top 5 most expensive BMW models (by average price).

SELECT Model, AVG(Price_USD) AS Avg_Price
FROM BMW_Sales
GROUP BY Model
ORDER BY Avg_Price DESC
LIMIT 5;
-- Q2. Which region has the highest total sales volume?

SELECT Region, SUM(Sales_Volume) AS Total_Sales
FROM BMW_Sales
GROUP BY Region
ORDER BY Total_Sales DESC
LIMIT 1;
-- Q3. Count of cars sold by fuel type.

SELECT Fuel_Type, COUNT(*) AS Total_Cars
FROM BMW_Sales
GROUP BY Fuel_Type;

-- Q4. Average mileage of cars with Automatic vs Manual transmission.

SELECT Transmission, AVG(Mileage_KM) AS Avg_Mileage
FROM BMW_Sales
GROUP BY Transmission;

-- Q5. Year with the highest sales volume.

SELECT Year, SUM(Sales_Volume) AS Total_Sales
FROM BMW_Sales
GROUP BY Year
ORDER BY Total_Sales DESC
LIMIT 1;
-- Q6. Most popular BMW color globally (highest sales volume).

SELECT Color, SUM(Sales_Volume) AS Total_Sales
FROM BMW_Sales
GROUP BY Color
ORDER BY Total_Sales DESC
LIMIT 1;

-- Q7. Find average price of Hybrid vs Petrol vs Diesel vs Electric cars.

SELECT Fuel_Type, AVG(Price_USD) AS Avg_Price
FROM BMW_Sales
GROUP BY Fuel_Type;

-- Q8. Show top 3 regions with highest sales of Electric BMWs.

SELECT Region, SUM(Sales_Volume) AS Electric_Sales
FROM BMW_Sales
WHERE Fuel_Type = 'Electric'
GROUP BY Region
ORDER BY Electric_Sales DESC
LIMIT 3;

Q9. Which BMW model has the highest average engine size?

SELECT Model, AVG(Engine_Size_L) AS Avg_Engine
FROM BMW_Sales
GROUP BY Model
ORDER BY Avg_Engine DESC
LIMIT 1;

-- Q10. Compare sales classification counts.

SELECT Sales_Classification, COUNT(*) AS Count
FROM BMW_Sales
GROUP BY Sales_Classification;