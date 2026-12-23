-- SQL EXAMINATION PRACTICE – SET A
-- Database: retail
-- MySQL 8.0+

/************************************************************
                    SET A – RETAIL SALES
************************************************************/
CREATE DATABASE retail;
USE retail;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(60),
    city VARCHAR(40),
    age INT
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    amount DECIMAL(10,2),
    payment_status VARCHAR(20)
);

INSERT INTO customers VALUES
(1, 'Aarav', 'Kochi', 24),
(2, 'Diya', 'Calicut', 29),
(3, 'Rohan', 'Chennai', 32),
(4, 'Maya', 'Bangalore', 27),
(5, 'Ishaan', 'Kochi', 35),
(6, 'Tara', 'Mumbai', 22),
(7, 'Neha', 'Delhi', 31),
(8, 'Kabir', 'Pune', 26);

INSERT INTO orders VALUES
(201, 1, '2026-01-05', 4500, 'Paid'),
(202, 2, '2026-01-08', 7200, 'Pending'),
(203, 1, '2026-02-12', 3100, 'Paid'),
(204, 3, '2026-02-15', 8900, 'Paid'),
(205, 4, '2026-03-02', 2500, 'Cancelled'),
(206, 5, '2026-03-10', 6400, 'Paid'),
(207, 6, '2026-03-18', 1800, 'Pending'),
(208, 3, '2026-04-01', 5600, 'Paid'),
(209, 7, '2026-04-11', 4200, 'Pending'),
(210, 8, '2026-04-20', 9900, 'Paid'),
(211, NULL, '2026-05-02', 1500, 'Pending');

-- Q1. Display all information about the customers.
select*from customers;
-- Q2. Add a column named email that can store up to 100 characters to the customers table.
alter table customers add column email varchar(100);
-- Q3. Change the customer_name column so it can store up to 100 characters.
alter table customers modify customer_name varchar(100);
-- Q4. Change the amount of order 205 to 3000.
select*from orders;
update orders set amount=3000 where order_id=205;
-- Q5. Display the names and cities of customers who are older than 25 and live in Kochi or Calicut.
select customer_name,city from customers where age>25 and city="kochi"or city="calicut";
-- Q6. Find the total, average, highest and lowest order amount, along with the number of orders.
select sum(amount) as total_amount,count(order_id) as number_of_orders from orders ;
select avg(amount)as average_amount,count(order_id) as number_of_orders from orders;
select max(amount)as highest_amount,count(order_id) as number_of_orders from orders;
select min(amount)as lowest_amount,count(order_id) as number_of_orders from orders;
-- Q7. display the total amount of orders and each payment status.
select payment_status, sum(amount) from orders group by payment_status;
-- Q8. Display the number of orders for each payment status, from the largest count to the smallest.
select payment_status,count(order_id) from orders group by payment_status order by count(order_id)desc;
-- Q9. Display orders with an amount above 3000, arranged from the highest amount to the lowest.
select *from orders where amount>3000 order by amount desc;
-- Q10. Display the first four orders when arranged from the newest order to the oldest.
select *from orders order by order_date desc limit 4;
-- Q11. Display orders that do not have a customer assigned.
select*from orders where customer_id is null;
-- Q12. Display every order ID and show 'Customer Missing' wherever its customer_id is not available.
select order_id,customer_id,ifnull(customer_id,"customer missing") from orders;
-- Q13. Display each customer's name in uppercase and the number of characters in the name.
select upper(customer_name) from customers;
select length(customer_name)from customers;
-- Q14. Display order ID, amount and a new status that says 'Large Order' for amounts of 6000 or more and 'Regular Order' otherwise.
select order_id,amount,
case
when amount>6000 then"large order" 
else "regular order"
end as order_status from orders;
-- Q15. Display customer names and classify their age: 'Young' below 25, 'Adult' from 25 to 34, and 'Senior' for 35 or above.
select customer_name,age,
case
when age<25 then"young"
when age between 25 and 34 then"adult"
else "Senior" 
end as age_category from customers;
-- Q16. Create a named temporary result containing orders above 5000 and display the order ID and amount from it.
with high_amount as(select order_id,amount>5000 from orders)
select*from high_amount;
-- Q17. Display each order ID with the name of the customer who placed it. Show only records that have a matching customer.
select orders.order_id,customers.customer_name from orders inner join customers on orders.customer_id=customers.customer_id;
-- Q18. Display every customer and any orders they have placed, including customers who have not placed an order.
select orders.order_id,customers.customer_name,orders.amount,customers.customer_id from customers left join orders on customers.customer_id=orders.customer_id;
-- Q19. Display every order and the matching customer details, including orders without a matching customer.
select orders.order_id,customers.customer_name,orders.amount,customers.customer_id from customers right join orders on customers.customer_id=orders.customer_id;
-- Q20. Display all customers and all orders in one result, including customers without orders and orders without a matching customer.
select orders.order_id,customers.customer_name,orders.amount,customers.customer_id from customers left join orders on customers.customer_id=orders.customer_id
union
select orders.order_id,customers.customer_name,orders.amount,customers.customer_id from customers right join orders on customers.customer_id=orders.customer_id;