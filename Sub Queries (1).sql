CREATE DATABASE SUBQUERY_PRACTICE;
USE SUBQUERY_PRACTICE;

CREATE TABLE Departments (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(50)
);

INSERT INTO Departments VALUES
(1, 'HR'),
(2, 'IT'),
(3, 'Sales'),
(4, 'Finance');

CREATE TABLE Employees (
    Emp_ID INT PRIMARY KEY,
    Emp_Name VARCHAR(50),
    Salary INT,
    Dept_ID INT
);

INSERT INTO Employees VALUES
(101, 'Arun', 30000, 1),
(102, 'Rahul', 45000, 2),
(103, 'Anu', 35000, 2),
(104, 'Meera', 50000, 3),
(105, 'Vishnu', 28000, 1),
(106, 'Sneha', 60000, 3),
(107, 'Kiran', 40000, 4),
(108, 'Akhil', 55000, 2),
(109, 'Neha', 32000, 4),
(110, 'Ravi', 48000, 3);
select*from departments;
select*from employees;
select*from employees where salary>35000;
select avg(salary)from employees;
select min(salary)from employees;
select max(salary)from employees;
select Emp_Name,salary from employees where salary=60000;
select Emp_Name,salary from employees where salary=28000;
select*from employees where salary=(select max(salary)from employees);   #subqueries
select*from employees where salary>(select avg(salary)from employees);
select*from employees where Dept_ID=(select Dept_ID from employees where Emp_Name="Rahul");
select Emp_Name,salary from employees;
select*from employees where salary<(select salary from employees where Emp_Name="meera");
select*from employees where salary>(select avg(salary)from employees where dept_id=(select Dept_id from departments where Dept_Name="IT"));
select *from employees where salary=(select avg(salary) from employees);
