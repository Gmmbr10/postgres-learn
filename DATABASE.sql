-- CREATE DATABASE
CREATE DATABASE test;

-- WRONG WAY TO CREATE TABLE
-- CREATE TABLE person (
--     id INT,
--     name VARCHAR(100),
--     gender CHAR(1),
--     date_of_birth DATE,
-- );

-- GREAT WAY TO CREATE TABLE, WITH CONSTRAINTS
CREATE TABLE person (
    per_id BIGSERIAL NOT NULL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    gender CHAR(1) NOT NULL,
    date_of_birth DATE NOT NULL,
    email VARCHAR(150)
);