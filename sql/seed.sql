-- Insert sample students
INSERT INTO students (name, age, grade)
VALUES
('Alice', 20, 'A'),
('Bob', 21, 'B'),
('Charlie', 19, 'A'),
('David', 22, 'C'),
('Emma', 20, 'B');

-- Insert sample courses
INSERT INTO courses (course_name, instructor)
VALUES
('Python', 'John'),
('Java', 'Mike'),
('PostgreSQL', 'David');

-- Assign courses to students
UPDATE students SET course_id = 1 WHERE id = 1;
UPDATE students SET course_id = 1 WHERE id = 2;


-- Day 40 - PostgreSQL JOIN Practice
-- Topic: Sample data for JOINs
-- Author: Shayan

-- Insert sample students
INSERT INTO students (name)
VALUES
('John'),
('Alice'),
('Bob'),
('David');

-- Insert sample courses
INSERT INTO courses (student_id, course_name)
VALUES
(1, 'Java'),
(1, 'SQL'),
(2, 'Python');

-----
