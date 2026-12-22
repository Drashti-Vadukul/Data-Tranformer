# 🚀 Data Transformer – SQL Database Project

<p align="center">
  <img src="https://img.shields.io/badge/SQL-Database-blue?style=for-the-badge&logo=mysql&logoColor=white" />
  <img src="https://img.shields.io/badge/MySQL-8.0-orange?style=for-the-badge&logo=mysql&logoColor=white" />
  <img src="https://img.shields.io/badge/Project-Learning%20Based-success?style=for-the-badge" />
</p>

## 📌 About the Project

**Data Transformer** is a SQL-based database project created to practice and understand important SQL concepts through practical examples.

The main purpose of this project is to learn how to retrieve, combine, filter, transform, and analyze data using SQL queries.

This project covers different SQL operations, including JOINs, Subqueries, Date Functions, String Functions, Window Functions, and CASE Statements.

By working on this project, I explored how SQL helps manage structured data and extract meaningful information from databases.

## 🎯 Project Objectives

- Understand the fundamentals of SQL.
- Learn how to retrieve data from multiple tables.
- Practice different types of JOIN operations.
- Understand and implement Subqueries.
- Work with SQL Date and String Functions.
- Perform calculations using Aggregate Functions.
- Learn Window Functions for data analysis.
- Categorize data using CASE Statements.
- Improve logical thinking and problem-solving skills.
- Build confidence in writing SQL queries.

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| MySQL | Database Management System |
| SQL | Query Language |
| MySQL Workbench / MySQL Client | Writing and Executing Queries |

## 🗄️ Database Overview

The project uses a database named **Data_Transformer**.

Three tables are created to store and manage different types of information.

### 1. Customers Table

Stores customer-related information.

| Column Name | Description |
|---|---|
| Customer_id | Unique Customer ID |
| FirstName | Customer's First Name |
| LastName | Customer's Last Name |
| Email | Customer Email |
| RegistrationDate | Customer Registration Date |

### 2. Orders Table

Stores customer order details.

| Column Name | Description |
|---|---|
| OrderId | Unique Order ID |
| Customer_id | Customer Reference ID |
| OrderDate | Date of Order |
| TotalAmount | Total Order Amount |

### 3. Employees Table

Stores employee information.

| Column Name | Description |
|---|---|
| EmployeeID | Unique Employee ID |
| FirstName | Employee First Name |
| LastName | Employee Last Name |
| Department | Employee Department |
| HireDate | Employee Joining Date |
| Salary | Employee Salary |

## 🔗 Database Relationships

The Customers and Orders tables are connected using the `Customer_id` column.

- One customer can place multiple orders.
- Each order is associated with a customer.
- Employees table stores separate employee information.

## 📚 SQL Concepts Covered

This project contains **17 practical SQL tasks**.

### 1. INNER JOIN

Retrieve customer details along with their corresponding orders.

**Concept:** Returns only matching records from both tables.

### 2. LEFT JOIN

Retrieve all customers and their corresponding orders, including customers who have not placed any orders.

**Concept:** Returns all records from the left table and matching records from the right table.

### 3. RIGHT JOIN

Retrieve all orders and their corresponding customer details.

**Concept:** Returns all records from the right table and matching records from the left table.

### 4. FULL OUTER JOIN

Retrieve all customers and all orders, including unmatched records.

**Concept:** Combines the results of LEFT JOIN and RIGHT JOIN.

**Note:** MySQL does not directly support FULL OUTER JOIN, so UNION is used to achieve the same result.

### 5. Subquery – Customers Above Average Order Amount

Find customers who have placed orders with an amount greater than the average order amount.

**Concept:** Uses a subquery with the AVG() function.

### 6. Subquery – Employees Above Average Salary

Find employees whose salary is greater than the average salary of all employees.

**Concept:** Uses a nested SELECT statement.

### 7. EXTRACT() Function

Extract the year and month from the OrderDate column.

**Concept:** Retrieves specific date parts from a date value.

### 8. DATEDIFF() Function

Calculate the number of days between the order date and the current date.

**Concept:** Finds the difference between two dates.

### 9. DATE_FORMAT() Function

Convert the order date into a readable format such as DD-MMM-YYYY.

**Concept:** Formats date values according to the required pattern.

### 10. CONCAT() Function

Combine FirstName and LastName to create a FullName column.

**Concept:** Joins multiple strings into one string.

### 11. REPLACE() Function

Replace a specific name or text with another value.

**Concept:** Replaces matching text inside a string.

### 12. UPPER() and LOWER() Functions

Convert FirstName into uppercase and LastName into lowercase.

**Concept:** Changes the letter case of text values.

### 13. TRIM() Function

Remove unnecessary spaces from the beginning and end of email values.

**Concept:** Cleans unwanted whitespace from strings.

### 14. SUM() OVER() Function

Calculate a running total of order amounts.

**Concept:** Uses a Window Function to calculate cumulative values.

### 15. RANK() Function

Rank orders based on their TotalAmount in descending order.

**Concept:** Assigns rankings to records based on specified values.

### 16. CASE Statement – Discount Calculation

Assign discounts based on order amounts.

- Amount greater than 1000 – 10% Discount
- Amount greater than 500 – 5% Discount
- Otherwise – 0% Discount

**Concept:** Applies conditional logic inside SQL queries.

### 17. CASE Statement – Salary Categorization

Categorize employee salaries into High, Medium, and Low categories.

**Concept:** Classifies records based on multiple conditions.

## 📊 Key SQL Functions Practiced

| Category | Functions |
|---|---|
| JOIN Operations | INNER JOIN, LEFT JOIN, RIGHT JOIN |
| Subqueries | SELECT, AVG() |
| Date Functions | EXTRACT(), DATEDIFF(), DATE_FORMAT() |
| String Functions | CONCAT(), REPLACE(), UPPER(), LOWER(), TRIM() |
| Aggregate Functions | SUM(), AVG() |
| Window Functions | SUM() OVER(), RANK() |
| Conditional Logic | CASE, WHEN, THEN, ELSE |

## 💡 What I Learned

While working on this project, I learned:

- How to work with multiple database tables.
- How to establish relationships between tables.
- How to retrieve matching and unmatched records.
- How to use subqueries for data filtering.
- How to manipulate and format dates.
- How to clean and transform text data.
- How to calculate running totals.
- How to rank records using Window Functions.
- How to apply conditional logic using CASE statements.
- How to solve practical database problems using SQL.

## 🚀 Skills Developed

- SQL Query Writing
- Database Management
- Data Retrieval
- Data Transformation
- Data Cleaning
- Data Analysis Fundamentals
- Logical Thinking
- Problem Solving


## ▶️ How to Run This Project

1. Install MySQL Server on your system.
2. Open MySQL Workbench or MySQL Command Line Client.
3. Create the database named `Data_Transformer`.
4. Create the Customers, Orders, and Employees tables.
5. Insert the sample records into the tables.
6. Execute the SQL queries one by one.
7. Check the output and understand the results.

## 🎓 Project Purpose

This project is part of my SQL learning journey as a BCA student.

It helped me move beyond basic SQL syntax and understand how different SQL concepts work together in practical database scenarios.

I believe that consistent practice and hands-on projects are important steps toward building a strong foundation in Data Analytics.

## 🔮 Future Learning Goals

I plan to continue improving my SQL knowledge by exploring:

- Advanced SQL Queries
- Common Table Expressions (CTEs)
- Stored Procedures
- Views
- Database Optimization
- SQL for Data Analytics
- Real-World Data Analysis Projects

## 🙌 Acknowledgement

This project represents my continuous learning and practice in SQL and database management.

I am thankful for the learning opportunities that help me improve my technical skills and develop a better understanding of data.

---

<p align="center">
  <b>✨ Learning SQL | Practicing Every Day | Growing Step by Step ✨</b>
</p>

<p align="center">
  Made with ❤️ as part of my SQL Learning Journey.
</p>

## 👩‍💻 Author

**Drashti Vasukul**

BCA Student | Learning AI, ML & Data Science | SQL Enthusiast

GitHub: [@Drashti-Vadukul](https://github.com/Drashti-Vadukul)