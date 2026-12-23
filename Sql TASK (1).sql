SELECT*FROM STUDENTS;
alter table students add column email varchar(30);
alter table students modify marks decimal(10,2);
update students set marks=90 where studentID=1;
update students set marks=marks*1.10 where department="commerce";
set sql_safe_updates=0;
alter table students rename column coursefee to course_fees;
alter table students rename column studentname to student_name;
alter table students drop email;
delete from students where department="commerce";
select*from students where marks>90;
select*from students where department="mathematics" and city="calicut";
select*from students where department="mathematics"or marks>90;
select*from students where marks between 80 and 95;
select sum(marks) as total_marks from students;
select avg(marks)as average_marks from students;
select min(marks)from students;
select count(studentID)from students;
select department,sum(marks) from students group by department order by sum(marks)asc;
select department,count(studentID) from students group by department order by count(studentID)asc;
select*from students order by marks asc;
select*from students order by marks desc limit 3;
select student_name,marks from students order by marks asc limit 3;
select department,avg(marks)from students group by department having avg(marks)>50;
alter table students add column phone_number int;
alter table students modify phone_number varchar(30);
update students set phone_number=487899764543 where studentID=13;
SET SQL_SAFE_UPDATES=0;
select*from students where phone_number is null;
select*from students where phone_number is not null;
select studentID,ifnull (phone_number,0) from students;
select ifnull(phone_number,"not available")from students;
select student_name,coalesce(phone_number,"not availablee")from students;
select*from departmentss;
select*from studentss;
select studentss.age,studentss.gender,studentss.city,departmentss.location from studentss inner join departmentss on studentss.dept_id=departmentss.dept_id where city="kochi";
select studentss.marks,studentss.dept_id,departmentss.dept_name from studentss right join departmentss on studentss.dept_id=departmentss.dept_id;
select student_name,marks,avg(marks) over() as average_marks from studentss;
select student_name,marks,row_number() over() as serial_number from studentss;                  #separate serial number
select student_name,marks,rank() over(order by marks desc) as rank_number from studentss;       #no repeated
select student_name,marks,dense_rank() over(order by marks desc) as rank_number from studentss; #repeated
select student_name,department,marks,rank() over(partition by department order by marks desc) as dept_rank from students;
select*from(select student_name,marks,dense_rank()over(order by marks desc)as ranks from students)as fgh where ranks=2;
with high_marks as(select*from students where marks>85)
select*from high_marks;
with average_marks as(select avg(marks) as avg_marks from students)
select*from average_marks;
with average_marks as(select avg(marks) as avg_marks from students)
select *from students where marks>(select avg_marks from average_marks);
select upper(gender)from students;
select concat(department,"-",marks)from students;
select substring(gender,2,4)from students;   #mid
select replace(gender,"a","@") from students;
select reverse(gender)from students;
select StudentName,marks,if(marks>90,"high marks","normal")as mark_status from studentss;
select studentname,marks,
case
when marks>90 then"high"
when marks>80 then"medium"
else "low"
end as mark_status from studentss;
