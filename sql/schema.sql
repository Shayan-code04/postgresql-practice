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