/*
CREATE DATABASE Students; --Creating a database

USE Students; ---Switch to the new database

*/

--Create a table called students
CREATE TABLE students(
	student_id INT PRIMARY KEY,
	first_name VARCHAR(50) NOT NULL,
	last_name VARCHAR(50) NOT NULL,
	date_of_birth DATE,
	email VARCHAR(100) UNIQUE,
	enrollment_date DATE
);

--Create a table courses
CREATE TABLE courses (
	course_id INT PRIMARY KEY,
	course_name VARCHAR(100) NOT NULL,
	credits INT CHECK (credits > 0)	
);

--CREATE enrollments table
CREATE TABLE enrollments(
	enrollment_id INT PRIMARY KEY,
	student_id INT,
	course_id INT,
	grade CHAR(2),
	FOREIGN KEY(student_id) REFERENCES students(student_id),
	FOREIGN KEY(course_id) REFERENCES courses(course_id)
);

















