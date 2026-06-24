-- Netflix Content Analytics Dashboard
-- Author: Hemanth Polasu

/* KPI Queries */

SELECT COUNT(*) AS Total_Titles
FROM netflix_titles;

SELECT COUNT(DISTINCT rating) AS Total_Ratings
FROM netflix_titles;

SELECT COUNT(DISTINCT listed_in) AS Total_Genres
FROM netflix_titles;

SELECT COUNT(DISTINCT country) AS Total_Countries
FROM netflix_titles;

SELECT ROUND(AVG(release_year),0) AS Average_Release_Year
FROM netflix_titles;

SELECT MAX(release_year) AS Latest_Release_Year
FROM netflix_titles;

/* Analysis Queries */

SELECT type, COUNT(*) AS Total_Content
FROM netflix_titles
GROUP BY type;

SELECT rating, COUNT(*) AS Total_Titles
FROM netflix_titles
GROUP BY rating
ORDER BY Total_Titles DESC;

SELECT country, COUNT(*) AS Total_Titles
FROM netflix_titles
WHERE country IS NOT NULL
GROUP BY country
ORDER BY Total_Titles DESC
LIMIT 10;

SELECT listed_in, COUNT(*) AS Total_Titles
FROM netflix_titles
GROUP BY listed_in
ORDER BY Total_Titles DESC
LIMIT 10;

SELECT release_year, COUNT(*) AS Total_Content
FROM netflix_titles
GROUP BY release_year
ORDER BY release_year;

SELECT release_year, type, COUNT(*) AS Total_Content
FROM netflix_titles
GROUP BY release_year, type
ORDER BY release_year;
