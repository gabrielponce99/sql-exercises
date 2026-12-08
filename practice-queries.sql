-- SELECT, ORDER BY and WHERE (Workbook 7a, Section 2-1, pp. 30-38)
-- Run one query at a time: click inside it, then Cmd+Shift+Enter / Ctrl+Shift+Enter.
USE sakila;

SELECT title, description
FROM film;

SELECT * FROM film;

SELECT title, description, length
FROM film
ORDER BY length;

SELECT title, description, film_id, length
FROM film
ORDER BY length DESC, film_id DESC;

SELECT * FROM customer
ORDER BY last_name;

SELECT * FROM film
WHERE rating = 'PG'
AND (length>=90 AND length<=120)
ORDER BY length DESC, title;