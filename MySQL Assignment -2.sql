create database Employee_Data;
Use Employee_Data;

Create Table Departments (
    Department_ID VARCHAR(15) PRIMARY KEY,
    Department_Name VARCHAR(50) NOT NULL UNIQUE
);

Create Table Location (
    Location_ID INT AUTO_INCREMENT PRIMARY KEY,
    Location_Name VARCHAR(50) NOT NULL UNIQUE
);

Create Table Employees (
	Employee_ID varchar (15) Primary key,
    Employee_Name varchar (50) Not Null,
    Gender Char(1) Check (Gender In ('M', 'F')),
    Age Int Check (Age >= 18),
    Hire_Date Date Default (Current_Date),
    Designation varchar (50),
    Department_ID varchar(15),
    Location_ID int,
     Salary Decimal(10,2),
    
    Foreign key (Department_ID) References Departments (Department_ID),
	Foreign key (Location_ID) References Location (Location_ID)
);

Insert into departments (department_id, department_name) Values
(1, 'Software Development'),
(2, 'Marketing'),
(3, 'Data Science'),
(4, 'Human Resources'),
(5, 'Product Management'),
(6, 'Content Creation'),
(7, 'Finance'),
(8, 'Design'),
(9, 'Research and Development'),
(10, 'Customer Support'),
(11, 'Business Development'),
(12, 'IT'),
(13, 'Operations');

Insert into location (Location_ID, Location_Name) Values
(001, 'Chennai'),
(002, 'Bangalore'),
(003, 'Hyderabad'),
(004, 'Pune');

Insert into employees (employee_id, employee_name, gender, age, hire_date, designation, department_id, location_id, salary) Values
(5001, 'Vihaan Singh', 'M', 27, '2015-01-20', 'Data Analyst', 3, 4, 60000),
(5002, 'Reyansh Singh', 'M', 31, '2015-03-10', 'Network Engineer', 12, 1, 80000),
(5003, 'Aaradhya Iyer', 'F', 26, '2015-05-20', 'Customer Support Executive', 10, 2, 45000),
(5004, 'Kiara Malhotra', 'F', 29, '2015-07-05', NULL, 8, 3, 70000),
(5005, 'Anvi Chaudhary', 'F', 25, '2015-09-11', 'Business Development Executive', 11, 1, 55000),
(5006, 'Dhruv Shetty', 'M', 28, '2015-11-20', 'UI Developer', 8, 2, 65000),
(5007, 'Anushka Singh', 'F', 32, '2016-01-15', 'Marketing Manager', 2, 3, 90000),
(5008, 'Diya Jha', 'F', 27, '2016-03-05', 'Graphic Designer', 8, 4, 70000),
(5009, 'Kiaan Desai', 'M', 30, '2016-05-20', 'Sales Executive', 11, 3, 55000),
(5010, 'Atharv Yadav', 'M', 29, '2016-07-10', 'Systems Administrator', 12, 4, 80000),
(5011, 'Saanvi Patel', 'F', 28, '2016-09-20', 'Marketing Analyst', 2, 1, 60000),
(5012, 'Myra Verma', 'F', 26, '2016-11-05', 'Operations Manager', 13, 2, 95000),
(5013, 'Arnav Rao', 'M', 33, '2017-01-20', 'Customer Success Manager', 10, 3, 75000),
(5014, 'Vihaan Mohan', 'M', 30, '2017-03-10', 'Supply Chain Analyst', 10, 2, 60000),
(5015, 'Ishaan Kumar', 'M', 27, '2017-05-20', 'Financial Analyst', 7, 1, 85000),
(5016, 'Zoya Khan', 'F', 31, '2017-07-05', 'Legal Counsel', 4, 4, 100000),
(5017, 'Kabir Nair', 'M', 28, '2017-09-11', 'IT Support Specialist', 12, 2, 80000),
(5018, 'Ishan Mishra', 'M', 25, '2017-11-20', 'Research Scientist', 9, 3, 75000),
(5019, 'Ishika Patel', 'F', 29, '2018-01-15', 'Talent Acquisition Specialist', 4, 4, 55000),
(5020, 'Aarav Nair', 'M', 32, '2018-03-05', 'Software Engineer', 1, 1, 90000),
(5021, 'Advik Kapoor', 'M', 26, '2018-05-20', 'Finance Analyst', 7, 3, 85000),
(5022, 'Aadhya Iyengar', 'F', 28, '2018-07-10', 'HR Specialist', 4, 4, 60000),
(5023, 'Anika Paul', 'F', 30, '2018-09-20', 'Public Relations Specialist', 2, 2, 70000),
(5024, 'Aryan Shetty', 'M', 27, '2018-11-05', 'Product Manager', 5, 1, 95000),
(5025, 'Avni Iyengar', 'F', 31, '2019-01-20', 'Data Scientist', 3, 4, 100000),
(5026, 'Vivaan Singh', 'M', 29, '2019-03-10', 'Business Analyst', 3, 2, 75000),
(5027, 'Ananya Paul', 'F', 32, '2019-05-20', 'Content Writer', 6, 3, 60000),
(5028, 'Anaya Kapoor', 'F', 26, '2019-07-05', 'Event Coordinator', 6, 1, 60000),
(5029, 'Arjun Kumar', 'M', 33, '2019-09-11', 'Quality Assurance Analyst', 12, 2, 80000),
(5030, 'Sara Iyer', 'F', 28, '2019-11-20', 'Project Manager', 5, 1, 90000);

Show Tables;

Select * from Departments;
Select * from Employees;
Select * from Location;

-- To retrieve distinct salaries from the Employees table
Select distinct Salary
from Employees;

-- Provide aliases for the "age" and "salary" columns as "Employee_Age" and "Employee_Salary", respectively
Select Age as Employee_Age,
	Salary as Employee_Salary
from Employees;

-- Retrieve employees with a salary greater than ₹50000 and hired before 2016-01-01
Select Employee_ID, Employee_Name, Hire_Date, Salary
from Employees
where Salary > 50000
and Hire_Date < '2016-01-01';

SET SQL_SAFE_UPDATES = 0;

-- Find the employee whose designation is missing and fill it with "Data Scientist"
Update Employees
Set Designation = 'Data Scientist'
where Designation is Null;

SET SQL_SAFE_UPDATES = 1;

-- To verify the update
Select Employee_ID, Employee_Name, Designation
from Employees
where Employee_ID = 5004;

-- Find employees sorted by department ID in ascending order and salary in descending order
Select Employee_ID, Employee_Name, Department_ID, Salary
from Employees
order by Salary desc;

Select Employee_ID, Employee_Name, Department_ID
from Employees
order by Department_ID asc;

-- Display the first 5 employees hired in the year 2018.
Select Employee_ID, Employee_Name, Hire_date
from Employees
where Hire_Date >= '2018-01-01'
and Hire_Date <= '2019-01-01'
order by Hire_date Asc 
Limit 5;
-- Or
Select Employee_ID, Employee_Name, Hire_date
from Employees
where Year(Hire_Date) = 2018
order by Hire_date Asc 
Limit 5;

-- Calculate the sum of all salaries in the Finance department
Select Sum(Salary) as Total_Salary_Finance
from Employees
where Department_ID = (
	Select Department_ID
    from Departments
    where Department_Name = 'Finance'
);

-- Find the minimum age among all employees
Select Min(Age) as Minimum_age
from Employees;

-- List the maximum salary for each location
Select e.Location_ID, 
	   l.Location_Name,
	Max(Salary) as Maximum_Salary
	from Employees as e
Inner Join Location as l
	on e.Location_id = l.Location_id
Group by Location_Name;

-- by location ID
Select location_ID, 
Max(Salary) as Maximum_Salary
from Employees
Group by Location_ID;

-- Calculate the average salary for each designation containing the word 'Analyst'.
Select Designation,
Avg(Salary) as Average_Salary_Analyst
from Employees
where Designation Like '%Analyst%'
Group by Designation;

-- Find departments with less than 3 employees
Select 
	d.Department_ID, 
    d.Department_Name,
Count(e.employee_ID) as Total_employees
from Departments as d
Left Join Employees as e
	on d.Department_ID = e.Department_ID
    Group By d.Department_ID
    Having Count(e.employee_ID) < 3;

-- Find locations with female employees whose average age is below 30
Select l.Location_ID, 
	   l.Location_Name,
       e.gender,
	Avg(e.age) as Average_Age
	from Employees as e
Inner Join Location as l
	on e.Location_id = l.Location_id
    where e.Gender = 'F'
Group by l.Location_Name
Having Avg(e.age) < 30;

Select Location_ID,
	Avg(age) as Average_Age
	from Employees
where Gender = 'F'
Group by Location_ID
Having Avg(age) < 30;

-- List employee names, their designations, and department names where employees are assigned to a department
Select 
	e.Employee_Name,
	e.Designation,
    d.Department_Name
from employees as e
Inner Join Departments as d
	on e.Department_ID = d.Department_ID;

-- List all departments along with the total number of employees in each department, including departments with no employees
Select d.Department_ID, d.Department_Name,
	Count(e.Employee_ID) as Number_of_Employees_Deptwise
    from Departments as d
Left Join Employees as e
	on d.Department_ID = e.Department_ID
    Group by d.Department_ID;

-- Display all locations along with the names of employees assigned to each location. If no employees are assigned to a location, display NULL for employee name.
Select l.Location_ID, l.Location_Name, e.Employee_Name
	from Employees as e
Right Join Location as l
	on e.Location_ID = l.Location_ID;












