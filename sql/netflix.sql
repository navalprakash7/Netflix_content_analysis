-- Creating Database
CREATE DATABASE netflix_db;
USE netflix_db;

-- Creating Table
CREATE TABLE netflix (
    show_id VARCHAR(10),
    type VARCHAR(20),
    title VARCHAR(255),
    director TEXT,
    cast TEXT,
    country VARCHAR(255),
    date_added DATE,
    release_year INT,
    rating VARCHAR(20),
    duration VARCHAR(50),
    listed_in TEXT,
    description TEXT,
    year_added INT,
    month_added VARCHAR(20)
);

-- Data import in table
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/cleaned_netflix_data.csv'
INTO TABLE netflix
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(show_id, type, title, director, cast, country, date_added,
 release_year, rating, duration, listed_in, description,
 year_added, month_added);
 
 -- 1. Movies vs TV Shows Distribution
SELECT type, COUNT(*) AS total_content
FROM netflix
GROUP BY type;

-- 2. Top 10 Countries with Most Content
SELECT country, COUNT(*) AS total_titles
FROM netflix
GROUP BY country
ORDER BY total_titles DESC
LIMIT 10;

-- 3. Top 10 Directors by Number of Titles
SELECT director, COUNT(*) AS most_titles
FROM netflix
WHERE director <> 'Unknown'
GROUP BY director, title
ORDER BY most_titles DESC
LIMIT 10;

-- 4. Content Rating Distribution
SELECT rating, COUNT(*) AS rating_distribution
FROM netflix
GROUP BY rating
ORDER BY rating_distribution DESC;

-- 5. Oldest Released Titles on Netflix
SELECT title, release_year
FROM netflix
ORDER BY release_year ASC
LIMIT 10;

-- 6. Newest Titles on Netflix
SELECT title, release_year
FROM netflix
ORDER BY release_year DESC
LIMIT 10;

-- 7. Number of Titles Released Per Year
SELECT release_year, COUNT(*) AS total_titles
FROM netflix
GROUP BY release_year
ORDER BY release_year DESC;

-- 8. Top 10 Most Common Genres
SELECT listed_in, COUNT(*) AS total_titles
FROM netflix
GROUP BY listed_in
ORDER BY total_titles DESC
LIMIT 10;

-- 9. Average Release Year by Content Type
SELECT type, AVG(release_year) AS avg_release_year
FROM netflix
GROUP BY type
ORDER BY avg_release_year DESC;

-- 10. Rank Ratings by Content Count
SELECT rating,  COUNT(*) AS total_titles,
RANK() OVER(ORDER BY COUNT(*) DESC) AS ranking
FROM netflix
GROUP BY rating

-- 11. Running Total of Content Released
SELECT release_year, COUNT(*) AS yearly_titles,
SUM(COUNT(*)) OVER(ORDER BY release_year) AS running_total
FROM netflix
GROUP BY release_year;

-- 12. Content Released Above Average Yearly Production
SELECT release_year,
COUNT(*) AS total_titles
FROM netflix
GROUP BY release_year
HAVING COUNT(*) >(SELECT AVG(title_count)FROM(
        SELECT COUNT(*) AS title_count
        FROM netflix
        GROUP BY release_year)t);
        
-- 13. Rank Years by Number of Releases
SELECT release_year, COUNT(*) AS total_titles,
DENSE_RANK() OVER(ORDER BY COUNT(*) DESC) AS ranking
FROM netflix
GROUP BY release_year;

-- 14. Difference Between Yearly Releases and Overall Average
SELECT release_year, COUNT(*) AS total_titles, COUNT(*) - AVG(COUNT(*)) OVER() AS difference
FROM netflix
GROUP BY release_year;

-- 15. Top 10 Actors Appearing Most Often
SELECT cast, COUNT(*) AS total_titles
FROM netflix
WHERE cast IS NOT NULL
GROUP BY cast
ORDER BY total_titles DESC
LIMIT 10;

