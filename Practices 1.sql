create database practice
use practice
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Age INT,
    DepartmentName VARCHAR(50),
    Salary DECIMAL(10, 2),
    DateOfJoining DATE
);
INSERT INTO Employees (EmployeeID, FirstName, LastName, Age, DepartmentName, Salary, DateOfJoining)
VALUES
(1, 'John', 'Doe', 30, 'HR', 55000, '2021-01-15'),
(2, 'Jane', 'Smith', 45, 'Finance', 65000, '2018-03-22'),
(3, 'Sam', 'Johnson', 34, 'IT', 75000, '2020-05-10'),
(4, 'Alice', 'Williams', 28, 'Marketing', 40000, '2022-07-30'),
(5, 'Bob', 'Brown', 38, 'Finance', 90000, '2015-11-11'),
(6, 'Charlie', 'Davis', 40, 'IT', 80000, '2019-08-05'),
(7, 'Eve', 'Miller', 25, 'HR', 42000, '2023-01-19'),
(8, 'David', 'Wilson', 50, 'Marketing', 60000, '2010-12-02'),
(9, 'Grace', 'Moore', 55, 'Finance', 95000, '2008-10-23'),
(10, 'Isaac', 'Taylor', 30, 'IT', 70000, '2021-09-14'),
(11, 'Sophia', 'Anderson', 60, 'HR', 40000, '2005-02-13'),
(12, 'Liam', 'Thomas', 23, 'Marketing', 35000, '2023-03-15'),
(13, 'Mia', 'Jackson', 28, 'Finance', 55000, '2022-06-25'),
(14, 'Noah', 'White', 35, 'IT', 78000, '2017-11-30'),
(15, 'Lucas', 'Harris', 42, 'HR', 48000, '2016-09-07'),
(16, 'Emma', 'Martin', 29, 'Finance', 60000, '2019-05-20'),
(17, 'Oliver', 'Garcia', 50, 'IT', 95000, '2011-01-10'),
(18, 'Amelia', 'Martinez', 34, 'Marketing', 53000, '2020-11-05'),
(19, 'James', 'Rodriguez', 41, 'HR', 50000, '2014-04-21'),
(20, 'Benjamin', 'Lopez', 29, 'Finance', 60000, '2021-03-14'),
(21, 'Harper', 'Gonzalez', 37, 'IT', 71000, '2018-08-12'),
(22, 'Jack', 'Perez', 45, 'Marketing', 65000, '2017-07-25'),
(23, 'Ava', 'Clark', 33, 'Finance', 62000, '2019-04-30'),
(24, 'Henry', 'Lewis', 31, 'HR', 49000, '2022-02-10'),
(25, 'Zoe', 'Young', 38, 'Marketing', 55000, '2015-06-03'),
(26, 'William', 'King', 43, 'IT', 82000, '2013-09-15'),
(27, 'Chloe', 'Scott', 36, 'HR', 47000, '2020-12-18'),
(28, 'Sebastian', 'Green', 47, 'Finance', 90000, '2016-02-28'),
(29, 'Lily', 'Adams', 26, 'Marketing', 46000, '2023-04-01'),
(30, 'Grace', 'Baker', 39, 'Finance', 67000, '2012-07-20');
---------------------------------------------------------------------------------------------------------------------------------------------------------
select * from Employees


                                                          -----Arithmetic Operators:
--How do you perform addition of two columns in SQL?
select FirstName,LastName,FirstName+LastName as FullName from Employees

--How do you subtract one column from another in SQL?
select FirstName,LastName,Salary,Salary-1000 as Total_Sal from Employees 
select FirstName,LastName,DateOfJoining,year(getdate()) as age  from Employees 

--How do you multiply two columns in SQL?
select FirstName,LastName,Salary,Salary*Salary as Total_Sal from Employees 


--What is the syntax for dividing two columns in SQL?
select FirstName,LastName,Age,Salary,Salary/10 as divide  from Employees 


--What will happen if you divide a number by zero in SQL Server?
--A)Divide by zero error
select FirstName,LastName,Age,Salary,Salary/0 as zero  from Employees 

--How can you calculate the modulus of two columns in SQL?
select FirstName,LastName,Age,Salary,Salary%age as Modulus  from Employees 

--What does the modulus operator do in SQL?
select 400/2 as mouses 

-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

-                                                                          ---Comparison Operators:
--What is the result of SELECT 5 = 5?
select * from Employees where EmployeeID=5
--How do you check if two columns are not equal in SQL?
select * from Employees where  FirstName<>LastName

--How can you compare if a column's value is greater than another in SQL?
select * from Employees where Salary>80000

--How do you check if one column is less than another in SQL?
select * from Employees where Salary<80000

--What will be the result of SELECT 5 > 10?
select * from Employees where EmployeeID >5 or EmployeeID >10

--How do you check if a column’s value is greater than or equal to another column in SQL?
select * from Employees where Salary >= 80000

--How would you check if a column’s value is less than or equal to another in SQL?
select * from Employees where Salary <= 80000

--How do you use the <> operator to find records that are not equal to a value in SQL?
select *, FirstName+LastName as FullName from Employees where Salary<>80000 


--What does != mean in SQL, and how is it used?
select * from Employees where  Salary!=80000
select *from Employees where  Salary<>80000
select * from Employees where not Salary=80000

--Can you use comparison operators to compare string values in SQL?
select * from Employees where FirstName=LastName
 
-------------------------------------------------------------------------------------------------------------------------------------------------------------------

                                                                            ---Logical Operators:
---What is the purpose of the AND operator in SQL?
select * from Employees where Salary>80000 and EmployeeID>5

--How do you use the OR operator in SQL to combine conditions?
select * from Employees where Salary>80000 or Salary=80000

---What does the NOT operator do in SQL?
select * from Employees where not salary=80000

---How would you write a SQL query to return records where age is greater than 20 AND the name starts with 'J'?

select *,FirstName+LastName as FullName from Employees where age>20 and FirstName like 'J%'

---How can you combine multiple conditions using AND and OR operators?
select * from Employees where Salary>70000 and EmployeeID>5 and DepartmentName = 'HR' or DepartmentName='it'

---Can the NOT operator be used with the IN clause in SQL?
select * from Employees where not Salary in (80000,95000,70000)

---How can you negate a condition using NOT?
select * from Employees where not Salary>80000

--What happens when you combine AND and OR operators in SQL? How is the precedence handled?
select * from Employees where Salary>70000  or EmployeeID>5 and DepartmentName in ('it','hr','finance')

---------------------------------------------------------------------------------------------------------------------------------------------------
                                                 --Set Operators:
--What is the UNION operator in SQL?
select * from Employees where EmployeeID in (1,4)
union
select * from Employees where EmployeeID in(2,3,5)

--How does UNION ALL differ from UNION?
select * from Employees 
union all
select * from Employees

--How do you use the INTERSECT operator in SQL?
select * from Employees where EmployeeID in (1,2,3)
intersect
select * from Employees where EmployeeID in(2,3,5)

--What does the EXCEPT operator do in SQL?
select * from Employees where EmployeeID in (1,2,3)
except
select * from Employees where EmployeeID in(2,3,5)

--Can you use set operators with SELECT queries that return different column numbers?
---A)No
select EmployeeID,FirstName,LastName from Employees where EmployeeID in (2,4)
union 
select EmployeeID,FirstName,LastName from Employees where EmployeeID in(2,3,5)

--Can you use UNION with SELECT queries that have different data types?
---A)NO
select EmployeeID,LastName,FirstName from Employees where EmployeeID in (2,4)
union 
select EmployeeID,FirstName,LastName from Employees where EmployeeID in(2,3,5)

--How would you combine the results of two SELECT queries without duplicates in SQL?
select EmployeeID,FirstName,LastName from Employees where EmployeeID in (2,4)
union 
select EmployeeID,FirstName,LastName from Employees where EmployeeID in(2,3,5)

--How would you find common rows between two SELECT queries using SQL?
select * from Employees where EmployeeID in (1,2,3)
intersect
select * from Employees where EmployeeID in(2,3,5)

--How can you retrieve rows that are in the first SELECT query but not in the second using SQL?
select * from Employees where EmployeeID in(2,3,5)
except
select * from Employees where EmployeeID in (1,2,3)

--What is the difference between EXCEPT and NOT EXISTS in SQL?


--------------------------------------------------------------------------------------------------------------------------------------------------------
                    ---Special Operators:
---How do you use the IN operator in SQL?
select *  from Employees where EmployeeID in (1,2,4,5,10)

--How do you use the BETWEEN operator in SQL?
select * from Employees where Salary between 20000 and 80000

--How does the LIKE operator work in SQL?
select * from Employees where FirstName like 'n%'

---What is the syntax for checking if a column value is NULL in SQL?
select * from Employees where Salary is null

--How can you retrieve records where a column’s value is between two numbers in SQL?
select * from Employees where EmployeeID between  10 and 30

---How do you find records where a column matches a pattern in SQL?
select * from Employees where FirstName like '_A%'

--How do you retrieve records where a column is not null in SQL?
select * from Employees where Salary  is not null

--How can you check if a string contains a certain pattern using LIKE in SQL?
select * from  Employees  where FirstName like 'S%a'

--How can you use IN with multiple values in SQL?
select *  from Employees where EmployeeID in (1,5,10,15,20)

--How would you retrieve records where a column value is null in SQL?
select * from Employees where EmployeeID is null

--What is the difference between IN and BETWEEN operators in SQL?
select * from Employees where EmployeeID in (1,6,7,9,10,3,4) and Salary between 80000 and 90000

--How can you use LIKE with wildcards in SQL?
select * from Employees where FirstName like '%ar%'

--What are the valid patterns you can use with the LIKE operator?
select * from Employees where FirstName like '___'

--How would you find records where the name starts with 'A' using the LIKE operator?
select * from Employees where FirstName like 'a%'

--How would you use the IS NULL operator in a SQL query?
select * from Employees  where Salary is null


-------------------------------------------------------------------------------------------------------------------------------------------------------------
                                                         --Combined Questions (Mixed Operators):
--How do you use AND with IN in SQL?
select * from Employees where EmployeeID in (1,2,3)  and Salary >50000

--How do you use OR with BETWEEN in SQL?
select * from Employees where EmployeeID in (10,24,6,30,26,27) and Salary between 50000 and 80000

--Write a SQL query that combines NOT with LIKE.
select * from Employees where FirstName not like 'a%'

--How can you use EXCEPT with WHERE in SQL?
select * from Employees where EmployeeID in (1,4,8)
except
select * from Employees where EmployeeID in(1,8)

--Write a query that finds records that match a pattern and fall within a range of values.
  select * from Employees where EmployeeID in (10,30,40,20,50,70) and FirstName like '%n'

--How can you combine UNION and NOT IN operators in SQL?
select * from Employees where EmployeeID not in (1,2,3)
union
select * from Employees where EmployeeID not in(4,5,6)

--How can you filter records that are both within a date range and a specific pattern using SQL?
select * from Employees where DateOfJoining between '2008-01-01' and '2020-12-31'

--How would you write a query that returns records where the column is greater than 100 OR it is NULL?
select * from Employees where Salary>70000 or Salary is null

--Write a SQL query that uses IN, BETWEEN, and LIKE together.
select * from Employees where EmployeeID in (14,30,4,6,10,5,25) and Salary between 50000 and 80000 and FirstName like 'g%'

--How would you find records where column1 is equal to 10 OR column2 is between 50 and 100?
select * from Employees where EmployeeID=10 or Salary between 50000 and 80000

--What does a query like SELECT * FROM table WHERE column1 NOT IN (10, 20, 30) do?
select * from  Employees where EmployeeID not in (10,20,30) 

--How can you combine INTERSECT with a WHERE clause in SQL?
select * from Employees where EmployeeID in(1,3,6)
intersect
select * from Employees where EmployeeID in(2,3,4)

--Write a SQL query using UNION to return all records from two tables.
select * from Employees 
union
select * from Employees

--How would you handle a situation where you want to avoid duplicates but need to compare multiple fields?
select * from Employees 
union
select * from Employees

--Write a SQL query that uses NOT and IN to return records that don't match a given list.
select * from Employees where EmployeeID not in (1,5,10,15,20,29,30)

--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

                                                    ----Queries with Conditions & Filtering:
--How would you select records where the age is between 18 and 30 using BETWEEN?
select * from Employees where age between 18 and 30

--Write a query to return names that start with 'S' using LIKE.
select * from Employees where FirstName like 's%'

--How do you find records where the date is not null?
select * from Employees where DateOfJoining is not null

--How can you find records where a column has a value between 10 and 20 but is not equal to 15?
select * from Employees where EmployeeID between 10 and 20 and EmployeeID <> 15

--Write a SQL query to select all records where the salary is greater than 50000 but less than 100000.
select * from Employees where Salary between 50000 and 100000

--Write a SQL query that returns all employees who have either 'Manager' as their title or an age between 30 and 50.
 select * from Employees where DepartmentName='Manager' or Age between 30 and 50

--How can you return all employees who have an ID in the list 1, 2, 5, 7 using IN?
select * from Employees where EmployeeID in (1,2,5,7)


--How would you filter results to find records where a column is not null and also falls within a specific range?
select * from Employees where salary is not null and salary between 50000 and 70000

------------------------------------------------------------------------------------------------------------------------------------------------------------------
select * from Employees
alter table employees add FullName varchar(20)
update Employees set FullName = FirstName +' '+LastName 
select * from Employees
update Employees set FirstName  = FullName
truncate table employees 
alter table employees drop column FullName
