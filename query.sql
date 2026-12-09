SELECT `name`, `department`, `salary` FROM `employees`
ORDER BY `salary` DESC
LIMIT 3;
-- Student Management System - Sample SQL Project
-- Database: MySQL 8.0+
-- Purpose: Demonstrates database design, sample data, joins, aggregation,
-- filtering, and useful reporting queries.
--
-- IMPORTANT:
-- This is a sample project. Review it, run it, and customize it to match
-- work you have genuinely completed before sharing it with an employer.


-- 1. Create tables
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS students;

CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) UNIQUE NOT NULL,
    department VARCHAR(60) NOT NULL,
    admission_date DATE NOT NULL
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    credits INT NOT NULL
);

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE NOT NULL,
    marks DECIMAL(5,2),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id),
    UNIQUE (student_id, course_id),
    CHECK (marks IS NULL OR (marks >= 0 AND marks <= 100))
);

-- 2. Insert sample data
INSERT INTO students (full_name, email, department, admission_date) VALUES
('Arun Kumar', 'arun@example.com', 'Computer Science', '2024-07-10'),
('Priya Sharma', 'priya@example.com', 'Information Technology', '2024-07-12'),
('Rahul Verma', 'rahul@example.com', 'Computer Science', '2024-07-15'),
('Divya Rao', 'divya@example.com', 'Electronics', '2024-07-18');

INSERT INTO courses (course_name, credits) VALUES
('Database Management Systems', 4),
('Python Programming', 3),
('Computer Networks', 3);

INSERT INTO enrollments (student_id, course_id, enrollment_date, marks) VALUES
(1, 1, '2024-08-01', 88.50),
(1, 2, '2024-08-01', 91.00),
(2, 1, '2024-08-02', 79.00),
(2, 3, '2024-08-02', 84.00),
(3, 1, '2024-08-03', 67.50),
(3, 2, '2024-08-03', 73.00),
(4, 3, '2024-08-04', 89.00);

-- 3. View all students
SELECT * FROM students;

-- 4. List students with their enrolled courses and marks (JOIN)
SELECT
    s.full_name,
    s.department,
    c.course_name,
    e.marks
FROM students AS s
JOIN enrollments AS e ON e.student_id = s.student_id
JOIN courses AS c ON c.course_id = e.course_id
ORDER BY s.full_name, c.course_name;

-- 5. Calculate each student's average marks
SELECT
    s.student_id,
    s.full_name,
    ROUND(AVG(e.marks), 2) AS average_marks
FROM students AS s
JOIN enrollments AS e ON e.student_id = s.student_id
GROUP BY s.student_id, s.full_name
ORDER BY average_marks DESC;

-- 6. Find students scoring 80 or above in any course
SELECT
    s.full_name,
    c.course_name,
    e.marks
FROM enrollments AS e
JOIN students AS s ON s.student_id = e.student_id
JOIN courses AS c ON c.course_id = e.course_id
WHERE e.marks >= 80
ORDER BY e.marks DESC;

-- 7. Count students in each department
SELECT
    department,
    COUNT(*) AS student_count
FROM students
GROUP BY department
ORDER BY student_count DESC;

-- 8. Find the highest mark in each course
SELECT
    c.course_name,
    MAX(e.marks) AS highest_mark
FROM courses AS c
JOIN enrollments AS e ON e.course_id = c.course_id
GROUP BY c.course_id, c.course_name;

-- 9. Update a student's mark (example)
-- UPDATE enrollments
-- SET marks = 90.00
-- WHERE student_id = 1 AND course_id = 1;

-- 10. Delete an example enrollment (kept commented to preserve sample data)
-- DELETE FROM enrollments
-- WHERE student_id = 4 AND course_id = 3;
