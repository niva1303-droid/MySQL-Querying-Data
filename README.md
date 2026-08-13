# 📘 Employee Database Management System using MySQL


## 📌 Project Overview
The project focuses on practicing SQL data retrieval, filtering, sorting, grouping, aggregate functions, and joins using MySQL. 


## 🎯 Objectives
The objective is to strengthen practical SQL skills by performing queries on an Employees database and extracting meaningful information from employee, department, and location data.


## 📚 SQL Concepts Covered

1. **Distinct Values** ↔️ Retrieve unique salary values from the Employees table using DISTINCT.

2. **Aliases** ↔️ Use AS to provide meaningful aliases such as:
Employee_Age
Employee_Salary

3. **WHERE Clause & Operators**

↔️ Filter employees based on salary and hiring date.

↔️ Identify employees with missing designations using IS NULL.

↔️ Update missing designation values to Data Scientist.

4. **Sorting and Grouping**

↔️ Use ORDER BY to sort employees by department and salary.

↔️ Use LIMIT to retrieve the first 5 employees hired in 2018.

↔️ Apply aggregate functions such as:
SUM()
MIN()
MAX()
AVG()
COUNT()

5. **GROUP BY**

↔️ Find the maximum salary for each location.

↔️ Calculate average salaries for designations containing "Analyst".

6. **HAVING**
   
↔️ Identify departments with fewer than 3 employees.

↔️ Find locations where female employees have an average age below 30.

7. **Joins**

The project demonstrates three important SQL joins:

***INNER JOIN*** – Retrieve employees assigned to departments.

***LEFT JOIN*** – Display all departments, including those without employees.

***RIGHT JOIN*** – Display all locations, including locations without assigned employees.


## 💻 Tools Used

MySQL

MySQL Workbench

## 📁 Repository Structure
```text
Employee-Database-Management-System/
|
├── README.md
├── Employee_Data.sql
└── Screenshots.pdf
```

## 🎯 Learning Outcomes

After completing this project, I gained practical experience in:

:high_brightness: Data filtering using WHERE

:high_brightness: Removing duplicate results using DISTINCT

:high_brightness: Creating readable column names using AS

:high_brightness: Sorting data using ORDER BY

:high_brightness: Limiting results using LIMIT

:high_brightness: Performing calculations using aggregate functions

:high_brightness: Grouping records using GROUP BY

:high_brightness: Filtering grouped results using HAVING

:high_brightness: Combining data from multiple tables using SQL joins

:high_brightness: Handling NULL values using IS NULL

:high_brightness: Writing practical SQL queries for data analysis

## 📖 Conclusion

This project provided hands-on experience with essential MySQL querying techniques used in data analysis. It helped build a strong foundation in filtering, aggregation, grouping, sorting, and joining relational data.




