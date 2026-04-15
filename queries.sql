create database if not exists ApexPlanet;
use ApexPlanet;

drop table Netflix;

create table Netflix(
show_id varchar(10),
type varchar(20),
title text,
director text, 
cast text,
country text,
data_added varchar(50),
release_year int,
rating varchar(10),
duration varchar(20),
listed_in text,
description text,
year_added varchar(50)
);

SELECT * FROM Netflix;

-- Movies vs TV shows
SELECT type, COUNT(*) AS total
FROM netflix
GROUP BY type;

-- Top 5 Countries
SELECT country, COUNT(*) AS total
FROM netflix
GROUP BY country
ORDER BY total DESC
LIMIT 5;

-- Content Added Per Year
SELECT year_added, COUNT(*) AS total
FROM netflix
GROUP BY year_added
ORDER BY year_added;

-- Top Genres
SELECT listed_in, COUNT(*) AS total
FROM netflix
GROUP BY listed_in
ORDER BY total DESC
LIMIT 5;

-- Top Directors
SELECT director, COUNT(*) AS total
FROM netflix
WHERE director IS NOT NULL
GROUP BY director
ORDER BY total DESC
LIMIT 5;

-- Average Release Year
SELECT AVG(release_year) FROM netflix;