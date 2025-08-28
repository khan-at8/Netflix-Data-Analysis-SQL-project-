create database netflixdb;
use netflixdb;
select * from netflix;


-- 1. Count the Number of Movies vs TV Shows
SELECT 
    type, COUNT(*)
FROM
    netflix
GROUP BY 1;


-- 2. Find the Most Common Rating for Movies and TV Shows
WITH RatingCounts AS (
    SELECT 
        type,
        rating,
        COUNT(*) AS rating_count
    FROM netflix
    GROUP BY type, rating
),
RankedRatings AS (
    SELECT 
        type,
        rating,
        rating_count,
        RANK() OVER (PARTITION BY type ORDER BY rating_count DESC) AS ranking
    FROM RatingCounts
)
SELECT 
    type,
    rating AS most_frequent_rating
FROM RankedRatings
WHERE ranking = 1;


-- 3. List All Movies Released in a Specific Year (e.g., 2020)
SELECT 
    *
FROM
    netflix
WHERE
    release_year = 2020;
    
    
-- 4. Identify the Longest Movie
SELECT 
    *
FROM
    netflix
WHERE
    type = 'movie'
        AND duration = (SELECT 
            MAX(duration)
        FROM
            netflix);
        
        
        
-- 5. Find Content Added in the Last 5 Years
SELECT 
    *
FROM
    netflix
WHERE
    date_added >= CURDATE() - INTERVAL 5 YEAR;
    

-- 6. Find All Movies/TV Shows by Director 'Rajiv Chilaka'
SELECT *
FROM (
SELECT *,
        UNNEST(STRING_TO_ARRAY(director, ', ')) AS director_name
    FROM netflixdb
) AS t
WHERE director_name = 'Rajiv Chilaka';


-- 7. List All TV Shows with More Than 5 Seasons
SELECT 
    *
FROM
    netflix
WHERE
    type = 'TV Show' AND duration > 5;
    
    
-- 8. Count the Number of Content Items in Each Genre
SELECT 
      listed_in,
      show_id
      from netflix;
      

      
-- 9. Find All Content Without a Director
SELECT * 
FROM netflix
WHERE director IS NULL;