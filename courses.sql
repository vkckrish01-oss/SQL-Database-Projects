-- Run in a fresh database. All names and marks are fictional.
CREATE TABLE students (id INTEGER PRIMARY KEY, name VARCHAR(50) NOT NULL);
CREATE TABLE courses (id INTEGER PRIMARY KEY, title VARCHAR(50) NOT NULL);
CREATE TABLE results (
    student_id INTEGER NOT NULL,
    course_id INTEGER NOT NULL,
    marks INTEGER NOT NULL CHECK (marks BETWEEN 0 AND 100),
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES students(id),
    FOREIGN KEY (course_id) REFERENCES courses(id)
);
INSERT INTO students VALUES (1,'Asha'),(2,'Ravi'),(3,'Neha');
INSERT INTO courses VALUES (1,'Python'),(2,'Databases');
INSERT INTO results VALUES (1,1,86),(1,2,94),(2,1,80);

SELECT s.name, COUNT(r.course_id) AS subjects, AVG(r.marks) AS average_marks
FROM students s LEFT JOIN results r ON s.id = r.student_id
GROUP BY s.id, s.name ORDER BY s.id;
