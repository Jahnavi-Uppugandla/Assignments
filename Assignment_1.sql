-- 1. Customers whose first name starts with J and who are active (63 rows)
SELECT customer_id, first_name, last_name
FROM sakila.customer
WHERE first_name LIKE 'J%' AND active = 1; 

-- 2. Films with ACTION in the title or WAR in the description (4 rows)
SELECT title, description
FROM sakila.film
WHERE title LIKE '%ACTION%' OR description LIKE '%WAR%'; 

-- 3. Customers not named SMITH whose first name ends with A (96 rows)
SELECT first_name, last_name
FROM sakila.customer
WHERE last_name <> 'SMITH' AND first_name LIKE '%a'; 

-- 4. Films with rental rate over 3.0 and a replacement cost (336 rows)
SELECT title, rental_rate, replacement_cost
FROM sakila.film
WHERE rental_rate > 3.0 AND replacement_cost IS NOT NULL; 

-- 5. Active customers in each store (2 rows)
SELECT store_id, COUNT(*) AS active_customers
FROM sakila.customer
WHERE active = 1
GROUP BY store_id; 

-- 6. Different film ratings (5 rows)
SELECT DISTINCT rating
FROM sakila.film;

-- 7. Films per rental duration, average length over 100 (5 rows)
SELECT rental_duration, COUNT(*) AS number_of_films, AVG(length) AS average_length
FROM sakila.film
GROUP BY rental_duration
HAVING AVG(length) > 100;

-- 8. Total paid per date, only days with over 100 payments (36 rows)
SELECT DATE(payment_date) AS pay_day, SUM(amount) AS total_paid, COUNT(*) AS number_of_payments
FROM sakila.payment
GROUP BY DATE(payment_date)
HAVING COUNT(*) > 100
ORDER BY pay_day;

-- 9. Customers with no email, or an email ending in .org (599 rows)
SELECT first_name, last_name, email
FROM sakila.customer
WHERE email IS NULL OR email LIKE '%.org';

-- 10. PG or G films, highest rental rate first (372 rows)
SELECT title, rating, rental_rate
FROM sakila.film
WHERE rating IN ('PG', 'G')
ORDER BY rental_rate DESC;

-- 11. Lengths shared by more than 5 films starting with T (0 rows)
SELECT length, COUNT(*) AS number_of_films
FROM sakila.film
WHERE title LIKE 'T%'
GROUP BY length
HAVING COUNT(*) > 5;

-- 12. Actors in more than 10 films (200 rows)
SELECT a.actor_id, a.first_name, a.last_name, COUNT(*) AS number_of_films
FROM sakila.actor AS a
JOIN sakila.film_actor AS fa ON a.actor_id = fa.actor_id
GROUP BY a.actor_id, a.first_name, a.last_name
HAVING COUNT(*) > 10;

-- 13. Top 5 films by rental rate, then length (5 rows)
SELECT title, rental_rate, length
FROM sakila.film
ORDER BY rental_rate DESC, length DESC
LIMIT 5;

-- 14. Customers by total rentals, most first (599 rows)
SELECT c.customer_id, c.first_name, c.last_name, COUNT(r.rental_id) AS total_rentals
FROM sakila.customer AS c
LEFT JOIN sakila.rental AS r ON c.customer_id = r.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_rentals DESC;

-- 15. Films that have never been rented (42 rows)
SELECT title
FROM sakila.film
WHERE film_id NOT IN (SELECT i.film_id
FROM sakila.inventory AS i
JOIN sakila.rental AS r ON i.inventory_id = r.inventory_id);