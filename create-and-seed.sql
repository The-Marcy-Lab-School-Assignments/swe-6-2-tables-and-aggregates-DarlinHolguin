-- create-and-seed.sql
-- Design and seed a table for ONE of the following scenarios:
--
--   A. A restaurant menu
--      Suggested columns: name, cuisine, price, vegetarian, calories, available
--
--   B. A music library
--      Suggested columns: title, artist, genre, year, duration_seconds, streams
--
--   C. A gym class schedule
--      Suggested columns: class_name, instructor, day_of_week, capacity, enrolled, difficulty
--
--   D. A movie collection
--      Suggested columns: title, director, genre, year, runtime_minutes, rating
--
--   E. A bookstore inventory
--      Suggested columns: title, author, genre, price, pages, in_stock
--
-- Requirements:
--   [x] Creates a new database with an appropriate name
--   [x] Connects to the database after creating it
--   [x] Creates a new table with an appropriate name
--   [x] The seed file can be executed multiple times without causing errors related to the database and/or table already existing
--   [x] The table has a primary key column with unique, auto-generated, and sequential values
--   [x] The table has at least 5 additional columns beyond the primary key
--   [x] The table has at least 3 different data types used
--   [x] The table has at least one `NOT NULL` constraint
--   [x] The table has at least one `DEFAULT` value
--   [x] The table has at least one `UNIQUE` constraint
--   [x] The table has at least 8 rows of seed data inserted

-- ============================================================
-- Step 1: Create the database
-- ============================================================
DROP DATABASE IF EXISTS movie_db;
CREATE DATABASE movie_db;
\c movie_db;


-- ============================================================
-- Step 2: Create the table
-- ============================================================
DROP TABLE IF EXISTS movies;
CREATE TABLE movies (
  id SERIAL PRIMARY KEY,
  title TEXT NOT NULL UNIQUE,
  director TEXT NOT NULL,
  genre TEXT NOT NULL,
  year INTEGER NOT NULL,
  duration INTEGER NOT NULL,
  rating NUMERIC(3, 1) DEFAULT 0.0
);

-- ============================================================
-- Step 3: Insert seed data (at least 8 rows)
-- ============================================================
INSERT INTO movies (title, director, genre, year, duration, rating) VALUES
('Interstellar', 'Christopher Nolan', 'Sci-Fi', 2014, 169, 8.6),
('Code 8', 'Jeff Chan', 'Sci-Fi', 2019, 98, 6.4),
('Code 8 Part II', 'Jeff Chan', 'Sci-Fi', 2024, 98, 6.2),
('The Maze Runner', 'Wes Ball', 'Action', 2014, 113, 6.8),
('Maze Runner: The Scorch Trials', 'Wes Ball', 'Action', 2015, 131, 6.3),
('Maze Runner: The Death Cure', 'Wes Ball', 'Action', 2018, 142, 6.3),
('iBoy', 'Adam Randall', 'Sci-Fi', 2017, 90, 6.0),
('Project Power', 'Henry Joost', 'Action', 2020, 111, 6.3);