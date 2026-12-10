-- SQL EXAMINATION PRACTICE – SET E
-- Extracted from the original five-set script.
-- Database: movies
-- MySQL 8.0+

/************************************************************
                  SET 5 – MOVIE BOOKINGS
************************************************************/
CREATE DATABASE IF NOT EXISTS movies;
USE movies;

CREATE TABLE movies (
    movie_id INT PRIMARY KEY,
    movie_title VARCHAR(80),
    genre VARCHAR(40),
    language_name VARCHAR(30)
);

CREATE TABLE bookings (
    booking_id INT PRIMARY KEY,
    movie_id INT,
    customer_name VARCHAR(60),
    booking_date DATE,
    tickets INT,
    total_amount DECIMAL(10,2)
);

INSERT INTO movies VALUES
(31, 'The Last Journey', 'Drama', 'Malayalam'),
(32, 'City Lights', 'Thriller', 'English'),
(33, 'Beyond The Hills', 'Drama', 'Malayalam'),
(34, 'Code Red', 'Action', 'Tamil'),
(35, 'Ocean Story', 'Adventure', 'English'),
(36, 'Hidden Truth', 'Mystery', 'Hindi');

INSERT INTO bookings VALUES
(501, 31, 'Asha', '2026-08-01', 2, 400),
(502, 32, 'Bilal', '2026-08-02', 3, 600),
(503, 31, 'Charan', '2026-08-03', 4, 800),
(504, 33, 'Deepa', '2026-08-04', 2, 400),
(505, 34, 'Eshan', '2026-08-05', 5, 1000),
(506, 35, 'Farah', '2026-08-06', 3, 750),
(507, 32, 'Gokul', '2026-08-07', 1, 200),
(508, 34, 'Hana', '2026-08-08', 2, 400),
(509, NULL, 'Imran', '2026-08-09', 2, 350),
(510, 35, 'Jiya', '2026-08-10', 4, 1000);
select*from bookings;
-- Q1. Display all information about the movies.
select *from movies;
-- Q2. Add a column named release_year that can store a four-digit year to the movies table.
alter table movies add column release_year int;
-- Q3. Change the movie_title column so it can store up to 120 characters.
alter table movies modify column movie_title varchar(120);
-- Q4. Change the total amount of booking 507 to 250.
update bookings set  total_amount=250 where booking_id=507;
-- Q5. Display movie titles in the Drama or Action genres and in Malayalam or Tamil.
select * from movies where movie_title="drama" or movie_title="action";
select*from movies where genre ="malayalam" or genre="tamil";
-- Q6. Find the total, average, highest and lowest booking amount, along with the number of bookings.
select sum(total_amount) from bookings;
select avg(total_amount)from bookings;
select max(total_amount) as highest_amount from bookings;
select min(total_amount) as lowest_amount from bookings;
-- Q7. Display the total number of tickets booked for each movie.
select movie_id,count(tickets) from bookings group by movie_id;
-- Q8. Display the total booking amount for each movie, from the highest amount to the lowest.
select movie_id,sum(total_amount) from bookings group by movie_id order by sum(total_amount) desc;
-- Q9. Display bookings with more than one ticket, arranged from the highest total amount to the lowest.
select*from bookings where tickets>1 order by tickets desc;
-- Q10. Display the first four bookings when arranged from the newest booking date to the oldest.
select*from bookings limit 4;
-- Q11. Display bookings that do not have a movie assigned.
select movie_id,customer_name from bookings where movie_id is null;
-- Q12. Display booking IDs and show 'Movie Not Assigned' wherever the movie ID is missing.
select booking_id,customer_name,ifnull(movie_id,"movie not assigned") from bookings;
-- Q13. Display movie titles in uppercase and show the number of characters in each title.
select upper(movie_title) from movies;
-- Q14. Display booking IDs and ticket counts with 'Group Booking' for four or more tickets and 'Regular Booking' otherwise.
select booking_id,tickets,if (tickets>=4,"group booking","regular booking")as ticket_count from bookings;
-- Q15. Classify bookings as 'High Value' for amounts of 800 or more, 'Medium Value' from 400 to 799, and 'Low Value' below 400.
select customer_name,total_amount,
case
when total_amount>=800 then"high avalue"
when total_amount >=400 then "medium value" 
else "low value" end as payment_status from bookings;
-- Q16. Create a named temporary result containing bookings with a total amount above 500 and display the booking ID and amount.
with temporary_result as (select booking_id,total_amount from bookings where total_amount>500 )
select*from temporary_result;
-- Q17. Display each booking with its movie title. Show only records that have a matching movie.
select bookings.booking_id,movies.movie_title from bookings inner join movies on movies.movie_id=bookings.movie_id;
-- Q18. Display every movie and its bookings, including movies with no bookings.
select bookings.booking_id,movies.movie_title from bookings left join movies on movies.movie_id=bookings.movie_id;
-- Q19. Display every booking and the matching movie details, including bookings without a movie assigned.
select bookings.booking_id,movies.movie_title from bookings right join movies on movies.movie_id=bookings.movie_id;
-- Q20. Display all movies and all bookings in one result, including unmatched records from both tables.
select bookings.booking_id,movies.movie_title from bookings left join movies on movies.movie_id=bookings.movie_id union select bookings.booking_id,movies.movie_title from bookings right join movies on movies.movie_id=bookings.movie_id;
