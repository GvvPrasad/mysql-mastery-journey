use sakila;

# Show the 10 longest films with title and length.
select title, length from film order by length desc limit 10;

# Show films with replacement_cost of 20.99 or more, highest cost first.
select title, replacement_cost  from film where replacement_cost  >= 20.99 order by replacement_cost  desc;

# Show the first 15 customers sorted by last_name ascending, then first_name descending.
select * from customer order by last_name asc, first_name desc limit 15;

# Show the 10 most recent rentals.
select rental_id, rental_date from rental order by rental_date desc limit 10;

# Show page 3 of films sorted by title, 20 per page. What goes wrong if titles tie, and how do you fix it?
/*
To display page 3 with a page size of 20, you need to skip the first 40 records (Pages 1 and 2) and fetch the next 20.

If multiple films share the exact same title, sorting by title alone results in an unstable sort order
Because databases do not guarantee how tied rows are sequenced internally, the application will experience two major flaws during pagination

Missing Data (Skipped Records): movie that was at the bottom of Box 2 suddenly shuffles to the top of Box 2 when you look away. 
When you open Box 3, you completely skip it

Duplicate Data (Ghost Records):movie you already saw in Box 2 shuffles down into Box 3. Now it looks like a duplicate

You fix this by creating a tie-breaker rule.
If the titles match, you tell the computer to look at a second, unique piece of information to break the tie—like the Release Year or the database ID number
*/
SELECT film_id, title FROM film ORDER BY title, film_id LIMIT 20 OFFSET 40;

# Show PG films longer than 120 minutes, shortest first.
select title, length from film where rating ='PG' and length >120 order by length asc;
