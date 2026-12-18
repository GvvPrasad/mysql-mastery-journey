use sakila;

# Show films rated PG, G or NC-17, using IN.
select title, rating from film where rating in ('PG', 'G', 'NC-17');

# Show films with length between 90 and 120, and prove that 90 and 120 are included.
SELECT title, length FROM film WHERE length BETWEEN 90 AND 120 ORDER BY length;
select count(title) from film where length between 90 and 120;
SELECT count(title) FROM film WHERE length >= 90 AND length <= 120;

# Show films whose title contains LOVE anywhere.
select title from film where title like '%LOVE%';

# Show titles that start with ZO, and titles that are exactly five characters long.
select title from film where title like 'ZO___';

# Show customers whose email ends with @sakilacustomer.org.
select title from film where title like '%@sakilacustomer.org';

# Show rentals from June 2005. Explain why BETWEEN '2005-06-01' AND '2005-06-30' can miss rows, and rewrite it safely.
Select count(*) from rental where rental_date between '2005-06-01' AND '2005-06-30';
Select count(*) from rental where rental_date >= '2005-06-01' AND rental_date <='2005-06-30';