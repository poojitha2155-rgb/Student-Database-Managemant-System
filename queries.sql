-- Display all students
SELECT * FROM Students;

-- Display all courses
SELECT * FROM Courses;

-- Display all enrollments
SELECT * FROM Enrollments;

-- Students from Chittoor
SELECT * FROM Students
WHERE city='Chittoor';

-- Students with marks above 80
SELECT * FROM Enrollments
WHERE marks>80;

-- Student name, course and marks
SELECT s.first_name, c.course_name, e.marks
FROM Students s
JOIN Enrollments e
ON s.student_id=e.student_id
JOIN Courses c
ON c.course_id=e.course_id;

-- Average marks
SELECT AVG(marks) AS AverageMarks
FROM Enrollments;

-- Highest marks
SELECT MAX(marks) AS HighestMarks
FROM Enrollments;

-- Total students
SELECT COUNT(*) AS TotalStudents
FROM Students;

-- Sort by marks
SELECT * FROM Enrollments
ORDER BY marks DESC;

-- Update student city
UPDATE Students
SET city='Tirupati'
WHERE student_id=1;

-- Delete enrollment
DELETE FROM Enrollments
WHERE enrollment_id=5;
