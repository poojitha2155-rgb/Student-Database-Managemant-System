
USE StudentDB;

-- ==========================================
-- SECTION 1: BASIC SQL QUERIES
-- ==========================================

-- 1. Display all students

SELECT * FROM Students;


-- 2. Display all courses

SELECT * FROM Courses;


-- 3. Display all departments

SELECT * FROM Departments;


-- 4. Display all enrollments

SELECT * FROM Enrollments;


-- ==========================================
-- SECTION 2: FILTERING AND SORTING
-- ==========================================

-- 5. Students from Chittoor

SELECT *
FROM Students
WHERE city = 'Chittoor';


-- 6. Students with marks above 80

SELECT *
FROM Enrollments
WHERE marks > 80;


-- 7. Students in Computer Science

SELECT s.*
FROM Students s
JOIN Departments d
ON s.department_id = d.department_id
WHERE d.department_name = 'Computer Science';


-- 8. Sort students alphabetically

SELECT *
FROM Students
ORDER BY first_name ASC;


-- 9. Find students from multiple cities

SELECT *
FROM Students
WHERE city IN ('Chittoor', 'Hyderabad');


-- 10. Find marks between 70 and 90

SELECT *
FROM Enrollments
WHERE marks BETWEEN 70 AND 90;


-- ==========================================
-- SECTION 3: JOINS
-- ==========================================

-- 11. Student name, course and marks

SELECT
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    c.course_name,
    e.marks
FROM Students s
JOIN Enrollments e
ON s.student_id = e.student_id
JOIN Courses c
ON e.course_id = c.course_id;


-- 12. Students with department names

SELECT
    s.first_name,
    s.last_name,
    d.department_name
FROM Students s
LEFT JOIN Departments d
ON s.department_id = d.department_id;


-- 13. Courses with department names

SELECT
    c.course_name,
    c.credits,
    d.department_name
FROM Courses c
JOIN Departments d
ON c.department_id = d.department_id;


-- 14. Students who have not enrolled in any course

SELECT
    s.student_id,
    s.first_name,
    s.last_name
FROM Students s
LEFT JOIN Enrollments e
ON s.student_id = e.student_id
WHERE e.enrollment_id IS NULL;


-- ==========================================
-- SECTION 4: AGGREGATE FUNCTIONS
-- ==========================================

-- 15. Total students

SELECT COUNT(*) AS total_students
FROM Students;


-- 16. Average marks

SELECT ROUND(AVG(marks), 2) AS average_marks
FROM Enrollments;


-- 17. Highest marks

SELECT MAX(marks) AS highest_marks
FROM Enrollments;


-- 18. Lowest marks

SELECT MIN(marks) AS lowest_marks
FROM Enrollments;


-- 19. Total enrollments

SELECT COUNT(*) AS total_enrollments
FROM Enrollments;


-- ==========================================
-- SECTION 5: GROUP BY AND HAVING
-- ==========================================

-- 20. Average marks for each course

SELECT
    c.course_name,
    ROUND(AVG(e.marks), 2) AS average_marks
FROM Courses c
JOIN Enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name;


-- 21. Number of students in each department

SELECT
    d.department_name,
    COUNT(s.student_id) AS total_students
FROM Departments d
LEFT JOIN Students s
ON d.department_id = s.department_id
GROUP BY d.department_id, d.department_name;


-- 22. Courses with average marks above 80

SELECT
    c.course_name,
    ROUND(AVG(e.marks), 2) AS average_marks
FROM Courses c
JOIN Enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
HAVING AVG(e.marks) > 80;


-- ==========================================
-- SECTION 6: CASE STATEMENTS
-- ==========================================

-- 23. Student grade classification

SELECT
    s.first_name,
    c.course_name,
    e.marks,

    CASE
        WHEN e.marks >= 90 THEN 'A'
        WHEN e.marks >= 80 THEN 'B'
        WHEN e.marks >= 70 THEN 'C'
        WHEN e.marks >= 60 THEN 'D'
        ELSE 'Fail'
    END AS grade

FROM Students s
JOIN Enrollments e
ON s.student_id = e.student_id
JOIN Courses c
ON e.course_id = c.course_id;


-- ==========================================
-- SECTION 7: SUBQUERIES
-- ==========================================

-- 24. Students scoring above average

SELECT
    s.first_name,
    s.last_name,
    e.marks
FROM Students s
JOIN Enrollments e
ON s.student_id = e.student_id
WHERE e.marks >
(
    SELECT AVG(marks)
    FROM Enrollments
);


-- 25. Student with highest marks

SELECT
    s.first_name,
    s.last_name,
    e.marks
FROM Students s
JOIN Enrollments e
ON s.student_id = e.student_id
WHERE e.marks =
(
    SELECT MAX(marks)
    FROM Enrollments
);


-- ==========================================
-- SECTION 8: WINDOW FUNCTIONS
-- ==========================================

-- 26. Rank students based on marks

SELECT
    s.first_name,
    c.course_name,
    e.marks,

    RANK() OVER (
        ORDER BY e.marks DESC
    ) AS student_rank

FROM Students s
JOIN Enrollments e
ON s.student_id = e.student_id
JOIN Courses c
ON e.course_id = c.course_id;


-- 27. Rank students within each course

SELECT
    c.course_name,
    s.first_name,
    e.marks,

    RANK() OVER (
        PARTITION BY c.course_id
        ORDER BY e.marks DESC
    ) AS course_rank

FROM Enrollments e
JOIN Students s
ON e.student_id = s.student_id
JOIN Courses c
ON e.course_id = c.course_id;


-- ==========================================
-- SECTION 9: COMMON TABLE EXPRESSIONS
-- ==========================================

-- 28. Students scoring above average

WITH AverageMarks AS
(
    SELECT AVG(marks) AS avg_marks
    FROM Enrollments
)

SELECT
    s.first_name,
    e.marks
FROM Students s
JOIN Enrollments e
ON s.student_id = e.student_id
CROSS JOIN AverageMarks a
WHERE e.marks > a.avg_marks;


-- ==========================================
-- SECTION 10: VIEWS
-- ==========================================

-- 29. Create student performance view

CREATE OR REPLACE VIEW StudentPerformance AS

SELECT
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    c.course_name,
    e.marks,
    e.status

FROM Students s
JOIN Enrollments e
ON s.student_id = e.student_id
JOIN Courses c
ON e.course_id = c.course_id;


-- 30. Retrieve student performance report

SELECT *
FROM StudentPerformance;


-- ==========================================
-- SECTION 11: UPDATE AND DELETE
-- ==========================================

-- 31. Update student city

UPDATE Students
SET city = 'Tirupati'
WHERE student_id = 1;


-- 32. Update student marks

UPDATE Enrollments
SET marks = 94
WHERE enrollment_id = 1;


-- 33. Delete a particular enrollment

-- Run only when you intentionally want to
-- remove this enrollment.

-- DELETE FROM Enrollments
-- WHERE enrollment_id = 12;


-- ==========================================
-- SECTION 12: BUSINESS REPORTS
-- ==========================================

-- 34. Overall student performance report

SELECT
    COUNT(DISTINCT s.student_id) AS total_students,
    COUNT(e.enrollment_id) AS total_enrollments,
    ROUND(AVG(e.marks), 2) AS average_marks,
    MAX(e.marks) AS highest_marks,
    MIN(e.marks) AS lowest_marks

FROM Students s
LEFT JOIN Enrollments e
ON s.student_id = e.student_id;


-- 35. Course performance report

SELECT
    c.course_name,
    COUNT(e.enrollment_id) AS enrolled_students,
    ROUND(AVG(e.marks), 2) AS average_marks,
    MAX(e.marks) AS highest_marks,
    MIN(e.marks) AS lowest_marks

FROM Courses c
LEFT JOIN Enrollments e
ON c.course_id = e.course_id

GROUP BY c.course_id, c.course_name

ORDER BY average_marks DESC;


-- 36. Department-wise student report

SELECT
    d.department_name,
    COUNT(DISTINCT s.student_id) AS total_students,
    COUNT(e.enrollment_id) AS total_enrollments,
    ROUND(AVG(e.marks), 2) AS average_marks

FROM Departments d

LEFT JOIN Students s
ON d.department_id = s.department_id

LEFT JOIN Enrollments e
ON s.student_id = e.student_id

GROUP BY d.department_id, d.department_name

ORDER BY average_marks DESC;
