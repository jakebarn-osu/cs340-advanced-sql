-- Find the film_title of all films which feature both UMA WOOD and FRED COSTNER
-- Order the results by film_title in descending order.
--  Warning: this is a tricky one and while the syntax is all things you know, you have to think a bit oustide the box 
--  to figure out how to get a table that shows pairs of actors in movies.
-- Put your query for Q5 here.
SELECT
    uma_wood.title AS film_title
FROM
    (
        -- get all of the films by Uma Wood
        SELECT
            f.film_id,
            f.title
        FROM
            film AS f
            JOIN film_actor AS fa ON f.film_id = fa.film_id
            JOIN actor AS a ON fa.actor_id = a.actor_id
        WHERE
            a.actor_id = (
                SELECT
                    actor_id
                FROM
                    actor
                WHERE
                    actor.first_name = "UMA"
                    AND actor.last_name = "WOOD"
            )
    ) AS uma_wood
    JOIN (
        -- get all of the films by Fred Costner
        SELECT
            f.film_id,
            f.title
        FROM
            film AS f
            JOIN film_actor AS fa ON f.film_id = fa.film_id
            JOIN actor AS a ON fa.actor_id = a.actor_id
        WHERE
            a.actor_id = (
                SELECT
                    actor_id
                FROM
                    actor
                WHERE
                    actor.first_name = "FRED"
                    AND actor.last_name = "COSTNER"
            )
    ) AS fred_costner
WHERE
    uma_wood.film_id = fred_costner.film_id
ORDER BY
    uma_wood.title DESC;