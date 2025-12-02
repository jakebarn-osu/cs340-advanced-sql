-- We want to find out how many of each category of film GRACE MOSTEL has starred in.
-- So return a table with category_name and the count as the number_of_films that GRACE was in that category.
-- Your query should return a non-null value for every category even if GRACE has been in no films in that category.
-- Order by the category name in descending order.
-- Put query for Q2 here
SELECT
    c.name AS category_name,
    count(f.title) AS number_of_films
FROM
    film f
    JOIN film_actor fa ON f.film_id = fa.film_id
    JOIN (
        SELECT
            *
        FROM
            actor a
        WHERE
            a.first_name = "GRACE"
            AND a.last_name = "MOSTEL"
    ) grace ON fa.actor_id = grace.actor_id
    JOIN film_category fc ON fc.film_id = f.film_id
    RIGHT JOIN category c ON fc.category_id = c.category_id
GROUP BY
    c.name
ORDER BY
    c.name DESC