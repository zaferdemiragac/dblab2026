# 1. Show the Quentin Tarantino films which have more than 500000 votes and produced before 2000.

USE movie_db;

SELECT title, votes, year
FROM movies
WHERE votes > 500000 AND year < 2000
  AND movie_id IN (
      SELECT md.movie_id
      FROM movie_directors md
      JOIN directors d ON md.director_id = d.director_id
      WHERE d.director_name = 'Quentin Tarantino'
  );

# 2. Show the films that Tom Hanks has act and have won more than 3 Oscars.

 
SELECT m.title, m.oscars
FROM movies m
JOIN movie_stars ms ON m.movie_id = ms.movie_id
JOIN stars s        ON ms.star_id = s.star_id
WHERE s.star_name = 'Tom Hanks' AND m.oscars > 3;

# 3. Show the history films produced in USA and whose duration is between 100-200 minutes.


SELECT m.title, m.duration, g.genre_name, c.country_name
FROM movies m
JOIN genres g              ON m.movie_id = g.movie_id
JOIN producer_countries pc ON m.movie_id = pc.movie_id
JOIN countries c           ON pc.country_id = c.country_id
WHERE g.genre_name = 'History'
  AND c.country_name = 'USA'
  AND m.duration BETWEEN 100 AND 200;

 
# 4.Compute the average budget of the films directed by Peter Jackson.

SELECT AVG(m.budget) AS avg_budget
FROM movies m
JOIN movie_directors md ON m.movie_id = md.movie_id
JOIN directors d        ON md.director_id = d.director_id
WHERE d.director_name = 'Peter Jackson';

# 5.Show the Francis Ford Coppola film that has the maximum budget.

select m.title , m.budget
from movies m
join movie_directors md on m.movie_id = md.movie_id
join directors d on d.director_id = md.director_id
where d.director_name = 'Francis Ford Coppola'
order by m.budget desc
limit 1;




# 6.Show the film that has the most vote and has been produced in USA.

select m.title , m.votes 
from movies m
join producer_countries pc on m.movie_id = pc.movie_id
join countries c on pc.country_id = c.country_id
where c.country_name = 'USA' order by m.votes desc
limit 1;



# 7. List all stars who have acted in more than 1 films

select s.star_name,count(ms.movie_id) as film_count
from stars s 
join movie_stars ms on s.star_id = ms.star_id
group by s.star_name
having film_count > 1;



