INSERT INTO students (name, marks,department) VALUES ('Kabir', 85, 'MECH');

SELECT students.name, students.department,courses.course_name, students.marks
FROM students
LEFT JOIN courses ON students.department = courses.department;

SELECT name, department, marks
FROM  students
WHERE marks > (SELECT AVG(marks)FROM students)
ORDER BY marks DESC;

SELECT name, marks,
CASE 
    WHEN marks >= 90 THEN 'A'
    WHEN marks >= 80 THEN 'B' 
    ELSE 'C'
END AS grade
FROM students;

SELECT department, COUNT(*)AS total_students, MAX(marks) AS highest_marks
FROM students
GROUP BY department 
HAVING COUNT(*) > 1;



