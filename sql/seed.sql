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