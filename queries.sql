CREATE TABLE students (
    id INTEGER PRIMARY KEY,
    name TEXT,
    marks INTEGER,
    department TEXT
);

INSERT INTO students(name, marks,department) VALUES
('Aarav', 88, 'CS'),
('Priya', 92, 'IT'),
('Rohan', 76, 'CS'),
('Sneha', 95, 'IT'),
('Vikram', 82, 'CS'),
('Ananya', 68, 'ENTC');

SELECT * FROM students;

SELECT name ,marks,department
FROM students 
WHERE marks >= 95
ORDER BY marks DESC;

SELECT department, COUNT(*) AS total_students, ROUNd(AVG(marks), 2) AS avg_marks
FROM students 
GROUP BY department;

CREATE TABLE courses (
    course_id INTEGER PRIMARY KEY ,
    department TEXT,
    course_name TEXT
);

INSERT INTO courses (department, course_name) VALUES
('CS','DBMS'),
('IT','Web Tech'),
('ENTC', 'Digital Electronic');

SELECT students.name, students.department, courses.course_name,students.marks
from students
INNER JOIN courses ON students.department = courses.department;

