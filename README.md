Altamayoz_HighSchool_DB

A relational database project built using SQL (MySQL) to manage student, teacher, and subject records for a fictional secondary school called “Al-Tamayoz.”

Project Overview

This project was developed to practice database design and SQL skills, covering database creation, data manipulation, querying, relationships, and advanced SQL concepts.

Database Tables

* Students: ID, name, gender, date of birth, enrollment date, email, academic level, track, and GPA.
* Teachers: ID, name, gender, date of birth, email, and office number.
* Subjects: ID and subject name.

Features Implemented

1. Database Creation & Data Management

* Creating databases and tables (DDL).
* Inserting sample data (6 students, 4 teachers, and 4 subjects).
* Displaying table contents.
* Updating records (UPDATE).
* Renaming tables (RENAME TABLE).
* Creating tables from query results (CREATE TABLE ... AS SELECT).

2. Data Retrieval & Filtering

* Sorting records (ORDER BY).
* Using column aliases (AS).
* Filtering students by GPA (top performers ≥90 and failing students <60).
* Pattern matching with LIKE.
* Filtering by academic level and track.
* Selecting unique values (DISTINCT).
* Counting records (COUNT).
* Text formatting (UPPER).

3. Aggregate & Date Functions

* Using aggregate functions (AVG, MAX, MIN, FLOOR).
* Calculating student age using date functions (TIMESTAMPDIFF).

4. Database Relationships

* Creating a many-to-many relationship between teachers and students.
* Creating a one-to-many relationship between subjects and teachers using foreign keys.
* Creating a many-to-many relationship between students and subjects.
* Using primary keys and foreign keys to establish relationships between tables.

5. Stored Procedures & Views

* Creating a stored procedure (student_info) to display student names and subject names.
* Executing stored procedures using CALL.
* Creating a view (teacher_info) to display teacher names, office numbers, and subject names.
* Displaying and dropping views (SELECT, DROP VIEW).

6. Indexes

* Creating an index on student names in ascending alphabetical order (CREATE INDEX).
* Displaying indexes (SHOW INDEX).
* Dropping indexes (DROP INDEX).

7. Additional SQL Operations

* Conditional record updates (UPDATE ... WHERE).
* Managing MySQL safe update mode (SQL_SAFE_UPDATES).
* Adding comments to SQL queries for better readability.

Tools Used

* MySQL Workbench
* SQL (MySQL)

Author

Shahd Abdulrhaman — Computer Science Graduate (2026)
