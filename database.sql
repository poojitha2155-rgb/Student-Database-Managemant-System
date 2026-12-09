-- ==========================================
-- STUDENT DATABASE MANAGEMENT SYSTEM
-- Database Setup
-- MySQL 8.0
-- ==========================================

CREATE DATABASE IF NOT EXISTS StudentDB;

USE StudentDB;

-- ==========================================
-- 1. DEPARTMENTS TABLE
-- ==========================================

CREATE TABLE Departments (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
);

-- ==========================================
-- 2. STUDENTS TABLE
-- ==========================================

CREATE TABLE Students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    gender VARCHAR(10),
    city VARCHAR(50),
    department_id INT,
    admission_date DATE DEFAULT (CURRENT_DATE),

    FOREIGN KEY (department_id)
    REFERENCES Departments(department_id),

    CHECK (gender IN ('Male', 'Female', 'Other'))
);

-- ==========================================
-- 3. COURSES TABLE
-- ==========================================

CREATE TABLE Courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL UNIQUE,
    credits INT NOT NULL,
    department_id INT,

    FOREIGN KEY (department_id)
    REFERENCES Departments(department_id),

    CHECK (credits BETWEEN 1 AND 10)
);

-- ==========================================
-- 4. ENROLLMENTS TABLE
-- ==========================================

CREATE TABLE Enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    marks DECIMAL(5,2),
    enrollment_date DATE DEFAULT (CURRENT_DATE),
    status VARCHAR(20) DEFAULT 'Enrolled',

    FOREIGN KEY (student_id)
    REFERENCES Students(student_id),

    FOREIGN KEY (course_id)
    REFERENCES Courses(course_id),

    UNIQUE (student_id, course_id),

    CHECK (marks IS NULL OR marks BETWEEN 0 AND 100),

    CHECK (status IN ('Enrolled', 'Completed', 'Dropped'))
);

-- ==========================================
-- 5. INDEXES
-- ==========================================

CREATE INDEX idx_student_city
ON Students(city);

CREATE INDEX idx_student_department
ON Students(department_id);

CREATE INDEX idx_course_department
ON Courses(department_id);

CREATE INDEX idx_enrollment_student
ON Enrollments(student_id);

CREATE INDEX idx_enrollment_course
ON Enrollments(course_id);

-- ==========================================
-- 6. INSERT DEPARTMENTS
-- ==========================================

INSERT INTO Departments (department_name)
VALUES
('Computer Science'),
('Information Technology'),
('Electronics'),
('Mechanical Engineering');

-- ==========================================
-- 7. INSERT STUDENTS
-- ==========================================

INSERT INTO Students
(first_name, last_name, email, gender, city, department_id)
VALUES
('Poojitha', 'N', 'poojitha@example.com', 'Female', 'Chittoor', 1),
('Rahul', 'K', 'rahul@example.com', 'Male', 'Hyderabad', 1),
('Anjali', 'R', 'anjali@example.com', 'Female', 'Bangalore', 2),
('Kiran', 'M', 'kiran@example.com', 'Male', 'Chennai', 3),
('Sneha', 'S', 'sneha@example.com', 'Female', 'Delhi', 1),
('Arjun', 'P', 'arjun@example.com', 'Male', 'Tirupati', 2),
('Divya', 'K', 'divya@example.com', 'Female', 'Hyderabad', 3),
('Varun', 'R', 'varun@example.com', 'Male', 'Chittoor', 1);

-- ==========================================
-- 8. INSERT COURSES
-- ==========================================

INSERT INTO Courses
(course_name, credits, department_id)
VALUES
('SQL', 4, 1),
('Python', 3, 1),
('Java', 4, 1),
('Data Analytics', 3, 2),
('Machine Learning', 4, 1),
('Database Management', 3, 2);

-- ==========================================
-- 9. INSERT ENROLLMENTS
-- ==========================================

INSERT INTO Enrollments
(student_id, course_id, marks, status)
VALUES
(1, 1, 92, 'Completed'),
(1, 2, 88, 'Completed'),
(2, 1, 75, 'Completed'),
(2, 3, 82, 'Completed'),
(3, 4, 90, 'Completed'),
(3, 6, 85, 'Completed'),
(4, 3, 81, 'Completed'),
(5, 2, 95, 'Completed'),
(5, 5, 91, 'Completed'),
(6, 4, 78, 'Completed'),
(7, 5, 89, 'Completed'),
(8, 1, 67, 'Completed');

-- ==========================================
-- DATABASE SETUP COMPLETED
-- ==========================================

SELECT 'Student Database Created Successfully'
AS Message;
