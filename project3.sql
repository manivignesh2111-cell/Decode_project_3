--Create data base--
CREATE DATABASE project3;
--Create Table sales_data----
CREATE TABLE sales_data (
    OrderID VARCHAR(20),
    Date TEXT,
    CustomerID VARCHAR(20),
    Product VARCHAR(100),
    Quantity INTEGER,
    UnitPrice NUMERIC(10,2),
    ShippingAddress TEXT,
    PaymentMethod VARCHAR(50),
    OrderStatus VARCHAR(50),
    TrackingNumber VARCHAR(50),
    ItemsInCart INTEGER,
    "No Coupon" VARCHAR(50),
    ReferralSource VARCHAR(50),
    TotalPrice NUMERIC(10,2)
);
-- 1.Display the data--
SELECT * FROM sales_data
SELECT COUNT(*) FROM sales_data;
--2.Display the first 10 records--
SELECT * FROM sales_data
LIMIT 10;
--3.Count the total number of orders--
SELECT COUNT(*) AS Total_Orders
FROM sales_data;
--4.Display orders with Quantity greater than 1--
SELECT *
FROM sales_data
WHERE Quantity > 1;
--5.Sort orders by Total Price (Highest to Lowest)--
SELECT *
FROM sales_data
ORDER BY TotalPrice DESC;
--6.Find the total sales--
SELECT SUM(TotalPrice) AS Total_Sales
FROM sales_data;
--7.Find the average order value--
SELECT AVG(TotalPrice) AS Average_Order_Value
FROM sales_data;
--8.Find the highest order value--
SELECT MAX(TotalPrice) AS Highest_Order_Value
FROM sales_data;
--9.Count orders by payment method--
SELECT PaymentMethod,
COUNT(*) AS Total_Orders
FROM sales_data
GROUP BY PaymentMethod;
--10.Calculate total sales for each product--
SELECT Product,
SUM(TotalPrice) AS Total_Sales
FROM sales_data
GROUP BY Product
ORDER BY Total_Sales DESC;
--11.Display products with total sales greater than 5000--
SELECT Product,
SUM(TotalPrice) AS Total_Sales
FROM sales_data
GROUP BY Product
HAVING SUM(TotalPrice) > 5000;