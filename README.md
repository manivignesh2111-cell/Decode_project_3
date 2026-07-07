# SQL Data Analysis Project

## Project Overview

This project demonstrates SQL data analysis using PostgreSQL on an e-commerce sales dataset. The objective is to analyze sales data and generate meaningful business insights using SQL queries.

---

## Tools Used

- PostgreSQL
- pgAdmin 4
- SQL
- GitHub

---

## Dataset

**Project1_Cleaned_Data.csv**

The dataset contains:

- OrderID
- Date
- CustomerID
- Product
- Quantity
- UnitPrice
- ShippingAddress
- PaymentMethod
- OrderStatus
- TrackingNumber
- ItemsInCart
- No Coupon
- ReferralSource
- TotalPrice

---

# SQL Queries

## 1. Display the First 10 Records

```sql
SELECT * FROM sales_data
LIMIT 10;
```

---

## 2. Count Total Orders

```sql
SELECT COUNT(*) AS Total_Orders
FROM sales_data;
```

---

## 3. Display Orders with Quantity Greater Than 5

```sql
SELECT *
FROM sales_data
WHERE Quantity > 5;
```

---

## 4. Sort Orders by Total Price (Highest First)

```sql
SELECT *
FROM sales_data
ORDER BY TotalPrice DESC;
```

---

## 5. Calculate Total Sales

```sql
SELECT SUM(TotalPrice) AS Total_Sales
FROM sales_data;
```

---

## 6. Calculate Average Order Value

```sql
SELECT AVG(TotalPrice) AS Average_Order_Value
FROM sales_data;
```

---

## 7. Find the Highest Order Value

```sql
SELECT MAX(TotalPrice) AS Highest_Order_Value
FROM sales_data;
```

---

## 8. Count Orders by Payment Method

```sql
SELECT PaymentMethod,
COUNT(*) AS Total_Orders
FROM sales_data
GROUP BY PaymentMethod;
```

---

## 9. Calculate Total Sales by Product

```sql
SELECT Product,
SUM(TotalPrice) AS Total_Sales
FROM sales_data
GROUP BY Product
ORDER BY Total_Sales DESC;
```

---

## 10. Display Products with Total Sales Greater Than 5000

```sql
SELECT Product,
SUM(TotalPrice) AS Total_Sales
FROM sales_data
GROUP BY Product
HAVING SUM(TotalPrice) > 5000;
```

---

# SQL Concepts Used

- SELECT
- WHERE
- ORDER BY
- GROUP BY
- COUNT()
- SUM()
- AVG()
- MAX()
- HAVING
- LIMIT

---

# Project Structure

```
SQL-Data-Analysis-Project/
│
├── project3.sql
├── Project1_Cleaned_Data.csv
├── README.md
└── screenshots/
```

---

# Learning Outcomes

- Imported CSV data into PostgreSQL
- Created SQL queries for business analysis
- Used filtering and sorting
- Performed aggregation using SQL functions
- Applied GROUP BY and HAVING
- Extracted business insights from raw data

---

# Author

**Vumnabad Vignesh**

B.Tech – Computer Science and Engineering

### Skills

- PostgreSQL
- SQL
- Data Analytics
- Excel
- Python
- Power BI

GitHub: https://github.com/YOUR_GITHUB_USERNAME

LinkedIn: https://www.linkedin.com/in/vumnabad-vignesh-463132346/

---

⭐ If you like this project, don't forget to star the repository!
