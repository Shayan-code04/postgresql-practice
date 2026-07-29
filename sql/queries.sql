-- 1. Show all students
SELECT * FROM students;

-- 2. Filter by exact age
SELECT * FROM students WHERE age = 20;

-- 3. Sort ascending / descending
SELECT * FROM students ORDER BY age;
SELECT * FROM students ORDER BY age DESC;

-- 4. Pattern matching - names starting with 'A'
SELECT * FROM students WHERE name LIKE 'A%';

-- 5. Range filter
SELECT * FROM students WHERE age BETWEEN 18 AND 22;

-- 6. Pagination
SELECT * FROM students LIMIT 3;
SELECT * FROM students LIMIT 3 OFFSET 2;

-- 7. Join students with their course
SELECT students.name, courses.course_name
FROM students
JOIN courses ON students.course_id = courses.course_id;




-- View all students

SELECT * FROM students;

-- View all courses

SELECT * FROM courses;

-- INNER JOIN
-- Returns only matching rows--

SELECT
    s.name,
    c.course_name
FROM students s
INNER JOIN courses c
ON s.id = c.student_id;


-- LEFT JOIN
-- Returns every student.
-- Students without courses will have NULL.

SELECT
    s.name,
    c.course_name
FROM students s
LEFT JOIN courses c
ON s.id = c.student_id;
-- RIGHT JOIN
-- Returns every course.
-- If a course has no matching student,
-- student columns become NULL.

SELECT
    s.name,
    c.course_name
FROM students s
RIGHT JOIN courses c
ON s.id = c.student_id;


-- Find students who have no course


SELECT
    s.name
FROM students s
LEFT JOIN courses c
ON s.id = c.student_id
WHERE c.student_id IS NULL;

-
-- Count number of courses per student


SELECT
    s.name,
    COUNT(c.id) AS total_courses
FROM students s
LEFT JOIN courses c
ON s.id = c.student_id
GROUP BY s.name;


-- Show students enrolled in SQL course


SELECT
    s.name
FROM students s
INNER JOIN courses c
ON s.id = c.student_id
WHERE c.course_name = 'SQL';

-- Count students in each grade
SELECT grade,
       COUNT(*) AS total_students
FROM students
GROUP BY grade;

-- Average age for each grade
SELECT grade,
       AVG(age) AS average_age
FROM students
GROUP BY grade;

-- Minimum and Maximum age for each grade
SELECT grade,
       MIN(age) AS youngest_student,
       MAX(age) AS oldest_student
FROM students
GROUP BY grade;

-- Total marks for each grade
SELECT grade,
       SUM(marks) AS total_marks
FROM students
GROUP BY grade;

-- Grades having more than 2 students
SELECT grade,
       COUNT(*) AS total_students
FROM students
GROUP BY grade
HAVING COUNT(*) > 2;

-- Grades with average marks greater than 85
SELECT grade,
       AVG(marks) AS average_marks
FROM students
GROUP BY grade
HAVING AVG(marks) > 85;

-- Count applications received by each company
SELECT company,
       COUNT(*) AS total_applications
FROM applications
GROUP BY company;

-- Company with the highest number of applications
SELECT company,
       COUNT(*) AS total_applications
FROM applications
GROUP BY company
ORDER BY total_applications DESC
LIMIT 1;

-- Students older than the average age
SELECT *
FROM students
WHERE age >
(
    SELECT AVG(age)
    FROM students
);

-- Count students per grade sorted by highest count
SELECT grade,
       COUNT(*) AS total_students
FROM students
GROUP BY grade
ORDER BY total_students DESC;

-- Average marks sorted from highest to lowest
SELECT grade,
       AVG(marks) AS average_marks
FROM students
GROUP BY grade
ORDER BY average_marks DESC;

----
-- Practice SELECT and JOIN queries

-- Display all users

SELECT * FROM users;

-- Display all jobs

SELECT * FROM jobs;

-- Display all interviews

SELECT * FROM interviews;

-- Show every user with their job applications

SELECT
    users.id,
    users.email,
    jobs.company,
    jobs.role,
    jobs.status
FROM users
JOIN jobs
ON users.id = jobs.user_id;

-- Show interview details for every job

SELECT
    users.email,
    jobs.company,
    jobs.role,
    interviews.interview_date,
    interviews.interview_type,
    interviews.result
FROM users
JOIN jobs
ON users.id = jobs.user_id
JOIN interviews
ON jobs.id = interviews.job_id;

-- Count the number of jobs in each status

SELECT
    status,
    COUNT(*) AS total_jobs
FROM jobs
GROUP BY status;

-- Display all unique companies

SELECT DISTINCT company
FROM jobs;

-- Display jobs applied after July 20, 2026

SELECT *
FROM jobs
WHERE applied_date > '2026-07-20';

-- Display only users who received an offer

SELECT
    users.email,
    jobs.company,
    jobs.role
FROM users
JOIN jobs
ON users.id = jobs.user_id
WHERE jobs.status = 'Offer';

-- Test ON DELETE CASCADE

DELETE FROM users
WHERE id = 5;

SELECT * FROM jobs;

SELECT * FROM interviews;