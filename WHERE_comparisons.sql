use sakila;

# Show title and rental_rate for films that cost more than 2.99 to rent.
select title, rental_rate from film where rental_rate >2.99;

# Show first_name, last_name and email of every active customer (active = 1).
select first_name, last_name, email from customer where active =1;

# Show films released in 2006.
select * from film where release_year = 2006;

# Show films rated 'PG' or 'PG-13' whose rental_duration is greater than 5.
select * from film where rating in ('PG', 'PG-13') and rental_duration > 5;

# Compare the row counts of rating = 'G' OR rating = 'PG' AND rental_rate = 0.99 and (rating = 'G' OR rating = 'PG') AND rental_rate = 0.99. Why do they differ?
/*
rating = 'G' OR rating = 'PG' AND rental_rate = 0.99
Evaluated as: rating = 'G' OR (rating = 'PG' AND rental_rate = 0.99)	
All 'G' rated films (regardless of price), PLUS only 'PG' films that cost $0.99.

(rating = 'G' OR rating = 'PG') AND rental_rate = 0.99
Evaluated exactly as written.	
Only films that are rated 'G' or 'PG' AND must also cost exactly $0.99.

The row counts differ because AND has a higher operator precedence than OR in SQL. 
Without parentheses, SQL evaluates the AND condition first before evaluating the OR condition.
*/
SELECT count(*) FROM film WHERE rating = 'G' OR rating = 'PG' AND rental_rate = 0.99;
SELECT count(*)  FROM film WHERE (rating = 'G' OR rating = 'PG') AND rental_rate = 0.99;

/*
The core difference is that BINARY enforces strict byte-by-byte comparisons based on numeric character values, 
whereas a Case-Sensitive (_CS) collation enforces linguistic rules where character case matters
*/
# Does WHERE first_name = 'mary' return the same rows as 'MARY'? Prove it, then prove the case-sensitive difference with BINARY.
SELECT * FROM customer WHERE first_name = 'mary';
SELECT * FROM customer WHERE first_name = 'MARY';
SELECT * FROM customer WHERE BINARY first_name = 'mary';   -- 0 rows
SELECT * FROM customer WHERE BINARY first_name = 'MARY';   -- 1 row