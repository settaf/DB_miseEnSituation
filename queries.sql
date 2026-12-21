-- ============================================================
-- Campus Academy — practice questions
-- Load create.sql, then insert.sql, then answer these in SQL.
-- Write your query under each question. Start simple, then
-- add filtering, ordering, calculating, grouping, and joining.
-- ============================================================


-- ------------------------------------------------------------
-- PART 1 — Simple SELECT
-- Read rows from one table. Choose columns. Limit the result.
-- ------------------------------------------------------------

-- 1. Show every column of every student.
SELECT * FROM students ;
-- 2. Show the name and building of every department.
SELECT name,building FROM departments;
-- 3. Show the first 5 students (any 5 rows is fine for now).
SELECT * FROM students 
ORDER BY student_id
LIMIT 5;

-- ------------------------------------------------------------
-- PART 2 — Filtering with WHERE
-- Keep only the rows that match a condition.
-- ------------------------------------------------------------

-- 4. List students who live in Madrid.
SELECT * FROM students 
WHERE city = "Madrid";
-- 5. List enrollments with a grade of 8 or higher.
SELECT * FROM enrollments 
WHERE grade >= 8;
-- 6. List students enrolled in 2024 who live in Barcelona.

SELECT s.first_name , e.enrolled_on
FROM students  AS s
JOIN enrollments  AS e
ON s.student_id = e.student_id
WHERE e.enrolled_on LIKE '%2024' AND s.city="Barcelona";

-- ------------------------------------------------------------
-- PART 3 — Ordering with ORDER BY
-- Sort the result. ASC is ascending, DESC is descending.
-- ------------------------------------------------------------


-- 7. List courses ordered by credits, from highest to lowest.
SELECT * FROM courses
ORDER BY credits DESC;
-- 8. List students ordered by city, then by last name.
SELECT * FROM students
ORDER BY city ,last_name;
-- ------------------------------------------------------------
-- PART 4 — Calculating
-- Build new values from existing columns.
-- ------------------------------------------------------------

-- 9. Show each teacher's first name, last name, and salary
--     after a 10% raise. Name the new column raised_salary.
SELECT first_name,last_name,ROUND(salary+salary/10,2) FROM teachers;

-- 10. Show each course title and its credits multiplied by 10
--     as credit_points.
SELECT title, credits*10 AS credit_points FROM courses;

-- 11. Show each graded enrollment and the grade as a percentage
--     out of 100. Name the column grade_percent.
--     Example: grade 8.50 becomes 85.00
SELECT grade*10 AS grade_percent FROM enrollments;

-- ------------------------------------------------------------
-- PART 5 — Grouping and aggregate functions
-- COUNT, SUM, AVG, MIN, MAX. Use GROUP BY. Filter groups with HAVING.
-- ------------------------------------------------------------


-- 12. How many students live in each city?
SELECT city,COUNT(*) AS NOMBRE_STUDENTS 
FROM students 
GROUP BY city;
-- 13. What is the average salary of all teachers?

SELECT ROUND(AVG(salary),2) AS Avarage_Salary FROM teachers;
-- 14. What is the average salary in each department_id?
SELECT department_id,ROUND(AVG(salary),2) AS Avarage_Salary FROM teachers GROUP BY department_id;
-- 15. How many courses does each teacher_id teach?
SELECT teacher_id,COUNT(course_id) FROM courses GROUP BY teacher_id;
-- 16. What is the highest, lowest, and average grade
--     in enrollments? Ignore rows where grade is NULL.
SELECT MIN(grade) AS min_grade ,MAX(grade) AS max_grade ,ROUND(AVG(grade),2) AS avg_grade FROM enrollments;
-- 17. How many enrollments does each course_id have?
SELECT course_id ,COUNT(enrollment_id) AS number_enralement FROM enrollments GROUP BY course_id;
-- 18. Which cities have more than 3 students?
--     Hint: GROUP BY,  HAVING
SELECT city ,COUNT(student_id) AS number_students 
FROM students 
GROUP BY city 
HAVING COUNT(student_id)  >= 3;


-- ------------------------------------------------------------
-- PART 6 — Joining tables
-- Combine rows from two or more tables using matching keys.
-- Look at erd.png if you are unsure which columns to match.
-- ------------------------------------------------------------

-- 19. List each teacher with the name of their department.
--     Show first_name, last_name, and the department name.
SELECT t.first_name, t.last_name,d.name  
FROM teachers t
INNER JOIN departments d 
ON t.department_id = d.department_id;




-- 20. List each course with the last name of the teacher who teaches it.

SELECT c.title,t.last_name 
FROM courses c
INNER JOIN teachers t
ON c.teacher_id = t.teacher_id;

-- 21. List each enrollment with the student's last name and the course title.
SELECT s.last_name,c.title
FROM enrollments e 
INNER JOIN students s ON e.student_id = s.student_id
INNER JOIN courses c ON e.course_id = c.course_id;


-- 22. List each course title, the teacher's last name, and the department name.

SELECT t.last_name,c.title,d.name
FROM courses c 
INNER JOIN teachers t ON c.teacher_id = t.teacher_id
INNER JOIN departments d ON t.department_id = d.department_id;

-- 23. List each student and how many courses they are enrolled in. Include students with zero enrollments.

SELECT s.last_name,COUNT(c.course_id) AS number_courses
FROM enrollments e 
INNER JOIN students s ON e.student_id = s.student_id
INNER JOIN courses c ON e.course_id = c.course_id
GROUP BY s.last_name;

-- 24. Which students have no enrollments?
SELECT s.last_name,COUNT(c.course_id) AS number_courses
FROM enrollments e 
INNER JOIN students s ON e.student_id = s.student_id
INNER JOIN courses c ON e.course_id = c.course_id
GROUP BY s.last_name
HAVING COUNT(c.course_id)=0;

-- 25. For each city, show the average grade of students from that city.

SELECT s.city,ROUND(AVG(e.grade),2) AS avg_grade
FROM enrollments e 
INNER JOIN students s ON e.student_id = s.student_id
GROUP BY s.city;
