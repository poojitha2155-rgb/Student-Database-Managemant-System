CREATE DATABASE StudentDB;

USE StudentDB;

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    gender VARCHAR(10),
    city VARCHAR(50)
);

CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50),
    credits INT
);

CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    marks INT,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

INSERT INTO Students VALUES
(1,'Poojitha','N','Female','Chittoor'),
(2,'Rahul','K','Male','Hyderabad'),
(3,'Anjali','R','Female','Bangalore'),
(4,'Kiran','M','Male','Chennai'),
(5,'Sneha','S','Female','Delhi');

INSERT INTO Courses VALUES
(101,'SQL',4),
(102,'Python',3),
(103,'Java',4);

INSERT INTO Enrollments VALUES
(1,1,101,92),
(2,2,102,75),
(3,3,103,88),
(4,4,101,81),
(5,5,102,95);
