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