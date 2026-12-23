use exam;
create table customer(customerid int primary key,customername varchar(30),city varchar(30),email varchar(50)unique);
select * from customer;
create table orders(orderid int primary key,customerid int,foreign key (customerid) references customer (customerid),orderdate date,product varchar(30),amount int,orderstatus varchar(50));
select*from orders;
select product,amount,if(amount<3000,"low","high")from orders;
select product,amount,
	case 
		when amount<3000 then"medium"
        when amount < 3500 then "hm"
        else "high" 
        end as category from orders;
use exam;
create table employes2(empID int,empname varchar(50),department varchar(50),salary int,bonus int,performance varchar(50));
desc employes2;
insert into employes2 values(1,"anjali","HR",30000,5000,"good"),(2,"rahul","IT",45000,null,"excellent"),(3,"sneha",null,35000,3000,"good"),(4,"arjun","sales",28000,null,null),(5,"meera","IT",50000,8000,"excellent"),(6,"faisal",null,32000,null,"average");
select*from employes2;
select empname,salary,
case
 when salary>=45000 then"high"
 when salary>=30000 then"medium"
 else "low"
 end as salary_criteria from employes2;
 select empname,salary,
 case when salary>45000 then salary*1.3
 when salary>30000 then salary*1.2
 else salary*1.1
 end as bonus_percentage_amt from employes2;