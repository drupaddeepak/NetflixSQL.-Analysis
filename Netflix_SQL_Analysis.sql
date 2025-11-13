
-- Top 10 movies with the highest IMDB scores
SELECT title, type, imdb_score
FROM shows_movies.titles
WHERE type = 'MOVIE'
ORDER BY imdb_score DESC
LIMIT 10;

-- Top 10 shows with the highest IMDB scores
SELECT title, type, imdb_score
FROM shows_movies.titles
WHERE type = 'SHOW'
ORDER BY imdb_score DESC
LIMIT 10;

-- Bottom 10 movies with the lowest IMDB scores
SELECT title, type, imdb_score
FROM shows_movies.titles
WHERE type = 'MOVIE'
ORDER BY imdb_score ASC
LIMIT 10;

-- Bottom 10 shows with the lowest IMDB scores
SELECT title, type, imdb_score
FROM shows_movies.titles
WHERE type = 'SHOW'
ORDER BY imdb_score ASC
LIMIT 10;



-- Compare average IMDB and TMDB ratings between movies and shows
SELECT 
    type,
    ROUND(AVG(imdb_score), 2) AS avg_imdb_score,
    ROUND(AVG(tmdb_score), 2) AS avg_tmdb_score
FROM shows_movies.titles
GROUP BY type;

-- Average scores grouped by production country
SELECT 
    production_countries,
    ROUND(AVG(imdb_score), 2) AS avg_imdb_score,
    ROUND(AVG(tmdb_score), 2) AS avg_tmdb_score
FROM shows_movies.titles
GROUP BY production_countries
ORDER BY avg_imdb_score DESC;

-- Average scores grouped by age certification
SELECT 
    age_certification,
    ROUND(AVG(imdb_score), 2) AS avg_imdb_score,
    ROUND(AVG(tmdb_score), 2) AS avg_tmdb_score
FROM shows_movies.titles
GROUP BY age_certification
ORDER BY avg_imdb_score DESC;



-- Count how many titles were released per decade (from 1940s onward)
SELECT 
    CONCAT(FLOOR(release_year / 10) * 10, 's') AS decade,
    COUNT(*) AS total_titles
FROM shows_movies.titles
WHERE release_year >= 1940
GROUP BY decade
ORDER BY decade;

-- Count how many titles were released each year
SELECT 
    release_year,
    COUNT(*) AS title_count
FROM shows_movies.titles
GROUP BY release_year
ORDER BY release_year DESC;



-- Top 5 most common movie age certifications
SELECT 
    age_certification,
    COUNT(*) AS certification_count
FROM shows_movies.titles
WHERE type = 'MOVIE'
  AND age_certification IS NOT NULL
GROUP BY age_certification
ORDER BY certification_count DESC
LIMIT 5;
*/

-- Top 20 actors with the most appearances
SELECT 
    name AS actor,
    COUNT(*) AS total_appearances
FROM shows_movies.credits
WHERE role = 'actor'
GROUP BY name
ORDER BY total_appearances DESC
LIMIT 20;

-- Top 20 directors with the most movies/shows directed
SELECT 
    name AS director,
    COUNT(*) AS total_titles
FROM shows_movies.credits
WHERE role = 'director'
GROUP BY name
ORDER BY total_titles DESC
LIMIT 20;

-- Average runtime (in minutes) for movies vs shows
SELECT 
    type AS content_type,
    ROUND(AVG(runtime), 2) AS avg_runtime_min
FROM shows_movies.titles
GROUP BY type;


-- Movies (2010 and later) along with their directors
SELECT 
    t.title,
    c.name AS director,
    t.release_year
FROM shows_movies.titles t
JOIN shows_movies.credits c ON t.id = c.id
WHERE t.type = 'MOVIE'
  AND t.release_year >= 2010
  AND c.role = 'director'
ORDER BY t.release_year DESC;

-- High-rated and popular movies with their directors
SELECT 
    t.title,
    c.name AS director
FROM shows_movies.titles t
JOIN shows_movies.credits c ON t.id = c.id
WHERE t.type = 'MOVIE'
  AND t.imdb_score > 7.5
  AND t.tmdb_popularity > 80
  AND c.role = 'director';


-- Most common movie genres
SELECT 
    genres,
    COUNT(*) AS total_titles
FROM shows_movies.titles
WHERE type = 'MOVIE'
GROUP BY genres
ORDER BY total_titles DESC
LIMIT 10;

-- Most common show genres
SELECT 
    genres,
    COUNT(*) AS total_titles
FROM shows_movies.titles
WHERE type = 'SHOW'
GROUP BY genres
ORDER BY total_titles DESC
LIMIT 10;

-- Top 3 most frequent movie genres
SELECT 
    genres,
    COUNT(*) AS genre_count
FROM shows_movies.titles
WHERE type = 'MOVIE'
GROUP BY genres
ORDER BY genre_count DESC
LIMIT 3;



-- Shows with the most seasons
SELECT 
    title,
    SUM(seasons) AS total_seasons
FROM shows_movies.titles
WHERE type = 'SHOW'
GROUP BY title
ORDER BY total_seasons DESC
LIMIT 10;


-- Actors who appeared in the most highly-rated titles
SELECT 
    c.name AS actor,
    COUNT(*) AS highly_rated_titles
FROM shows_movies.credits c
JOIN shows_movies.titles t ON c.id = t.id
WHERE c.role = 'actor'
  AND t.imdb_score > 8.0
  AND t.tmdb_score > 8.0
GROUP BY c.name
ORDER BY highly_rated_titles DESC;

-- Actors/actresses who played the same character in multiple titles
SELECT 
    c.name AS actor_actress,
    c.character,
    COUNT(DISTINCT t.title) AS num_titles
FROM shows_movies.credits c
JOIN shows_movies.titles t ON c.id = t.id
WHERE c.role IN ('actor', 'actress')
GROUP BY c.name, c.character
HAVING COUNT(DISTINCT t.title) > 1
ORDER BY num_titles DESC;

-- Average IMDB score for leading actors/actresses
SELECT 
    c.name AS actor_actress,
    ROUND(AVG(t.imdb_score), 2) AS avg_imdb_score
FROM shows_movies.credits c
JOIN shows_movies.titles t ON c.id = t.id
WHERE c.role IN ('actor', 'actress')
  AND LOWER(c.character) LIKE '%lead%'
GROUP BY c.name
ORDER BY avg_imdb_score DESC;




















