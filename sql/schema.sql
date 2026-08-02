-- Create practice database (run this once, outside psql or via \c after creating)
-- CREATE DATABASE practice_db;

-- Students table
CREATE TABLE students (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    age INTEGER,
    grade VARCHAR(10)
);

-- Courses table
CREATE TABLE courses (
    course_id SERIAL PRIMARY KEY,
    course_name VARCHAR(100),
    instructor VARCHAR(100)
);

-- Link students to courses
ALTER TABLE students
ADD COLUMN course_id INT;


-- Topic: Creating tables for JOIN operations

-- Remove existing tables if they exist
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS students;

-- Create Students table
CREATE TABLE students (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL
);

-- Create Courses table
CREATE TABLE courses (
    id SERIAL PRIMARY KEY,
    student_id INT,
    course_name VARCHAR(50) NOT NULL,

    -- Foreign Key links each course to a student
    FOREIGN KEY (student_id)
    REFERENCES students(id)
);


-- PostgreSQL Mini Project
-- Create the Job Tracker database schema

DROP SCHEMA public CASCADE;
CREATE SCHEMA public;

-- Create the users table

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT NOW()
);

-- Create the jobs table

CREATE TABLE jobs (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    company VARCHAR(255) NOT NULL,
    role VARCHAR(255) NOT NULL,
    status VARCHAR(50) NOT NULL,
    applied_date DATE,
    notes TEXT,

    CONSTRAINT fk_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
        ON DELETE CASCADE
);

-- Create the interviews table

CREATE TABLE interviews (
    id SERIAL PRIMARY KEY,
    job_id INTEGER NOT NULL,
    interview_date DATE NOT NULL,
    interview_type VARCHAR(100),
    result VARCHAR(50),
    notes TEXT,

    CONSTRAINT fk_job
        FOREIGN KEY (job_id)
        REFERENCES jobs(id)
        ON DELETE CASCADE
);

-- View all users
SELECT * FROM users;

-- View all jobs
SELECT * FROM jobs;

-- Inner Join
SELECT
    users.id,
    users.email,
    jobs.company,
    jobs.status
FROM users
JOIN jobs
ON users.id = jobs.user_id;

-- Find all Applied jobs
SELECT *
FROM jobs
WHERE status = 'Applied';

-- Find all jobs for a specific user
SELECT *
FROM jobs
WHERE user_id = 1;

-- Count jobs by status
SELECT
    status,
    COUNT(*) AS total_jobs
FROM jobs
GROUP BY status;

-- Count jobs for each user
SELECT
    user_id,
    COUNT(*) AS total_jobs
FROM jobs
GROUP BY user_id;

-- EXPLAIN ANALYZE Examples

EXPLAIN ANALYZE
SELECT *
FROM jobs
WHERE user_id = 1;

EXPLAIN ANALYZE
SELECT *
FROM users
WHERE email = 'raj@example.com';

EXPLAIN ANALYZE
SELECT *
FROM jobs
WHERE status = 'Applied';

EXPLAIN ANALYZE
SELECT
    users.email,
    jobs.company,
    jobs.status
FROM users
JOIN jobs
ON users.id = jobs.user_id;