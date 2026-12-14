use altamayoz_highschool ;
--  Create a many-to-many relationship between teachers and students
CREATE TABLE teacher_student (
    teacher_id INT,
    student_id INT,
    PRIMARY KEY (teacher_id, student_id),
    FOREIGN KEY (teacher_id) REFERENCES teachers(Teachers_ID),
    FOREIGN KEY (student_id) REFERENCES students(Students_ID)
);

--  Create a one-to-many relationship between subjects and teachers
ALTER TABLE teachers
ADD COLUMN Subject_id INT,
ADD FOREIGN KEY (Subject_id) REFERENCES subject_list(Subjects_ID);

-- Assign one subject to each teacher
UPDATE teachers
SET Subject_id = (SELECT MIN(Subjects_ID) FROM subject_list)
WHERE Teachers_ID > 0;

--  Create a many-to-many relationship between subjects and students
CREATE TABLE student_subject (
    student_id INT,
    subject_id INT,
    PRIMARY KEY (student_id, subject_id),
    FOREIGN KEY (student_id) REFERENCES students(Students_ID),
    FOREIGN KEY (subject_id) REFERENCES subject_list(Subjects_ID)
);

-- Insert all students with all subjects
INSERT INTO student_subject (student_id, subject_id)
SELECT st.Students_ID, sb.Subjects_ID
FROM students st
CROSS JOIN subject_list sb;

--  Create a procedure named student_info to display student names and subject names
DELIMITER //

CREATE PROCEDURE student_info()
BEGIN
    SELECT st.Students_name, sb.Subjects_name
    FROM students st
    INNER JOIN student_subject ss ON st.Students_ID = ss.student_id
    INNER JOIN subject_list sb ON sb.Subjects_ID = ss.subject_id;
END//

DELIMITER ;

-- Call the student_info procedure
CALL student_info();

--  Create a view named teacher_info containing teacher name, office number, and subject name
CREATE VIEW teacher_info AS
SELECT t.Teachers_name, t.Office_number, s.Subjects_name
FROM teachers t
INNER JOIN subject_list s ON t.Subject_id = s.Subjects_ID;

-- Display the teacher_info view
SELECT * FROM teacher_info;

-- Delete the teacher_info view
DROP VIEW teacher_info;

--  Create an index to search student names in alphabetical order
CREATE INDEX idx_student_name ON students (Students_name ASC);

-- Display the index
SHOW INDEX FROM students;

-- Delete the index
DROP INDEX idx_student_name ON students;