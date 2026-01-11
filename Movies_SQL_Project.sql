-- -----------------------------------------
-- Movies Database SQL Project
-- Author: Yamuna
-- -----------------------------------------

-- To create Database 
CREATE DATABASE IF NOT EXISTS movies_db;
USE movies_db;

-- Actors Table 
CREATE TABLE IF NOT EXISTS actors (
    actor_id INT PRIMARY KEY,
    name VARCHAR(100),
    dob DATE,
    gender CHAR(1),
    nationality VARCHAR(50),
    debut_year INT
);

-- insert this code to the actors table
INSERT INTO actors VALUES
(1,'Prabhas','1979-10-23','M','Indian',2002),
(2,'Anushka Shetty','1981-11-07','F','Indian',2005),
(3,'Allu Arjun','1983-04-08','M','Indian',2003),
(4,'Ram Charan','1985-03-27','M','Indian',2007),
(5,'Nani','1984-02-24','M','Indian',2008),
(6,'Mahesh Babu','1975-08-09','M','Indian',1999),
(7,'Vijay Deverakonda','1989-05-09','M','Indian',2011);

--  Directors Table 
CREATE TABLE IF NOT EXISTS directors (
    director_id INT PRIMARY KEY,
    name VARCHAR(100),
    dob DATE,
    nationality VARCHAR(50),
    awards INT
);

-- insert this code to the directorts table
INSERT INTO directors VALUES
(1,'S S Rajamouli','1973-10-10','Indian',5),
(2,'Trivikram Srinivas','1971-11-07','Indian',3),
(3,'Sukumar','1970-01-11','Indian',4);

-- Movies Table 
CREATE TABLE IF NOT EXISTS movies (
    movie_id INT PRIMARY KEY,
    title VARCHAR(100),
    release_year INT,
    genre VARCHAR(50),
    language VARCHAR(20),
    duration_minutes INT,
    rating DECIMAL(3,1),
    directors_id INT,
    FOREIGN KEY (directors_id) REFERENCES directors(director_id)
);

-- insert this code to the movies table
INSERT INTO movies VALUES
(1,'Baahubali: The Beginning',2015,'Action/Fantasy','TELUGU',159,8.2,1),
(2,'Baahubali: The Conclusion',2017,'Action/Fantasy','TELUGU',167,8.3,1),
(3,'RRR',2022,'Action/Drama','TELUGU',182,8.8,1),
(4,'Pokiri',2006,'Action/Crime','TELUGU',164,8.0,3),
(5,'Eega',2012,'Fantasy/Thriller','TELUGU',134,7.8,1),
(6,'Arjun Reddy',2017,'Romance/Drama','TELUGU',182,7.7,3),
(7,'Magadheera',2009,'Action/Fantasy','TELUGU',147,7.9,1);

-- Movies Cast Table 
CREATE TABLE IF NOT EXISTS movies_cast (
    cast_id INT PRIMARY KEY,
    movie_id INT,
    actor_id INT,
    role_name VARCHAR(100),
    FOREIGN KEY (movie_id) REFERENCES movies(movie_id),
    FOREIGN KEY (actor_id) REFERENCES actors(actor_id)
);

-- insert this code to movie cast table
INSERT INTO movies_cast VALUES
(1,1,1,'Baahubali'),
(2,1,2,'Devasena'),
(3,3,4,'Alluri Sitarama Raju'),
(4,4,6,'Krishna Manohar'),
(5,5,5,'Nani'),
(6,6,7,'Arjun Reddy'),
(7,7,4,'Kala Bhairava');

-- Box Office Table 
CREATE TABLE IF NOT EXISTS box_office (
    movie_id INT PRIMARY KEY,
    budget BIGINT,
    box_office_collection BIGINT,
    domestic_collection BIGINT,
    international_collection BIGINT,
    FOREIGN KEY (movie_id) REFERENCES movies(movie_id)
);

-- insert this code to the box office table
INSERT INTO box_office VALUES
(1,1800000000,6500000000,4500000000,2000000000),
(2,2500000000,18000000000,6000000000,12000000000),
(3,5500000000,12000000000,4500000000,7500000000),
(4,350000000,1500000000,900000000,600000000),
(5,300000000,1300000000,800000000,500000000),
(6,40000000,510000000,310000000,200000000),
(7,400000000,7500000000,3500000000,4000000000);

-- -----------------------------------------
-- SAMPLE QUERIES
-- -----------------------------------------

-- 1. View all movies
SELECT * FROM movies;
-- View all actors
SELECT* FROM actors;
-- View all directors
SELECT* FROM directors;
-- View all movies_cast
SELECT* FROM movies_cast;
-- View all box_office
SELECT* FROM box_office;

-- 2. First movies based on release year
SELECT * FROM movies
ORDER BY release_year ASC;

-- 3. Movies with actor names (JOIN)
SELECT m.title, a.name AS actor_name
FROM movies m
JOIN movies_cast mc ON m.movie_id = mc.movie_id
JOIN actors a ON mc.actor_id = a.actor_id;

-- 4. Box office collections
SELECT m.title, b.box_office_collection
FROM movies m
JOIN box_office b ON m.movie_id = b.movie_id;

-- 5. Average movie rating
SELECT AVG(rating) AS average_rating FROM movies;