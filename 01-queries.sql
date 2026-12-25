INSERT INTO students (name, marks,department) VALUES ('Kabir', 85, 'MECH');

SELECT students.name, students.department,courses.course_name, students.marks
FROM students
LEFT JOIN courses ON students.department = courses.department;

SELECT name, department, marks
FROM  students
WHERE marks > (SELECT AVG(marks)FROM 