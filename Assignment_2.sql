-- 1. Duplicate customers, checked by name and email instead of customer_id (0 rows = no duplicates)
SELECT first_name, last_name, email, COUNT(*) AS times_found
FROM sakila.customer
GROUP BY first_name, last_name, email
HAVING COUNT(*) > 1;

-- 2. How many times the letter 'a' appears in film descriptions
SELECT SUM(LENGTH(description) - LENGTH(REPLACE(LOWER(description), 'a', ''))) AS total_a
FROM sakila.film;

-- 2 (extra). The same count for each film
SELECT title, LENGTH(description) - LENGTH(REPLACE(LOWER(description), 'a', '')) AS count_a
FROM sakila.film;

-- 3. How many times each vowel appears in film descriptions
SELECT
  SUM(LENGTH(description) - LENGTH(REPLACE(LOWER(description), 'a', ''))) AS total_a,
  SUM(LENGTH(description) - LENGTH(REPLACE(LOWER(description), 'e', ''))) AS total_e,
  SUM(LENGTH(description) - LENGTH(REPLACE(LOWER(description), 'i', ''))) AS total_i,
  SUM(LENGTH(description) - LENGTH(REPLACE(LOWER(description), 'o', ''))) AS total_o,
  SUM(LENGTH(description) - LENGTH(REPLACE(LOWER(description), 'u', ''))) AS total_u
FROM sakila.film;

-- 4.1 Payments by each customer, month wise
SELECT customer_id, YEAR(payment_date) AS pay_year, MONTH(payment_date) AS pay_month, SUM(amount) AS total_paid
FROM sakila.payment
GROUP BY customer_id, YEAR(payment_date), MONTH(payment_date)
ORDER BY customer_id, pay_year, pay_month;

-- 4.2 Payments by each customer, year wise
SELECT customer_id, YEAR(payment_date) AS pay_year, SUM(amount) AS total_paid
FROM sakila.payment
GROUP BY customer_id, YEAR(payment_date)
ORDER BY customer_id, pay_year;

-- 4.3 Payments by each customer, week wise
SELECT customer_id, YEAR(payment_date) AS pay_year, WEEK(payment_date) AS pay_week, SUM(amount) AS total_paid
FROM sakila.payment
GROUP BY customer_id, YEAR(payment_date), WEEK(payment_date)
ORDER BY customer_id, pay_year, pay_week;

-- 5. Is the year a leap year? Change the date to test another year
SELECT
  CASE
    WHEN YEAR('2024-01-01') % 400 = 0 THEN 'Leap year'
    WHEN YEAR('2024-01-01') % 100 = 0 THEN 'Not a leap year'
    WHEN YEAR('2024-01-01') % 4 = 0 THEN 'Leap year'
    ELSE 'Not a leap year'
  END AS result;

-- 6. Days remaining in the current year from today
SELECT DATEDIFF(CONCAT(YEAR(CURDATE()), '-12-31'), CURDATE()) AS days_remaining;

-- 7. Quarter for each payment date
SELECT payment_id, payment_date, CONCAT('Q', QUARTER(payment_date)) AS payment_quarter
FROM sakila.payment;
