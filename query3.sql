-- Find the actor_id, first_name, last_name and total_combined_film_length of Drama films for every actor.
-- That is the result should list the names of all of the actors(even if an actor has not been in any Drama films)
-- and the total length of Drama films they have been in.
-- Look at the category table to figure out how to filter data for Drama films.
-- Order your results by all the actors first_name in ascending order.
-- Put query for Q3 here
SELECT
    a.actor_id,
    a.first_name,
    a.last_name,
    COALESCE(sum(f.length), 0) total_combined_film_length
FROM
    actor a
    JOIN film_actor fa ON fa.actor_id = a.actor_id
    JOIN film_category fc ON fc.film_id = fa.film_id
    LEFT JOIN film f ON fc.film_id = f.film_id
    AND fc.category_id = (
        SELECT
            category_id
        FROM
            category
        WHERE
            name = "Drama"
    )
GROUP BY
    a.actor_id
ORDER BY
    a.first_name ASC