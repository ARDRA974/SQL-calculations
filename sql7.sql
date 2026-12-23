
create table EMP_INFO(EMPLOYEE_ID INT,EMPLOYEE_NAME VARCHAR(50),AGE INT,GENDER VARCHAR(10),DEPARTMENT VARCHAR(30),SALARY DECIMAL(10,2),JOINING_DATE DATE,EMAIL VARCHAR(100));
INSERT into EMP_INFO values(101,"Shemil",25,"MALE","IT",35000.00,"2026-01-15","shemil@gmail.com"),(102,"shibila",24,"female","HR",28000.00,"2026-03-10","shibila@gmail.com"),(103,"fuaad",26,"male","finance",42000.00,"2023-01-20","fuaad@gmail.com"),(104,"ziya",23,"female","IT",50000.00,"2022-11-05","ziya@gmail.com"),(105,"anchana",24,"female","marketing",32000.00,"2023-01-02","anchana@gmail.com"),(106,"hajira",22,"female","IT",40000.00,"2022-03-20","hajira@gmail.com");
select * from EMP_INFO;
show databases;
create database company;
use company;