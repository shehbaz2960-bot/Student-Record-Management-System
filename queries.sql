SELECT c.course_name, AVG(r.marks) AS avg_marks
FROM Results r
JOIN Courses c ON r.course_id = c.course_id
GROUP BY c.course_name;


SELECT s.name, SUM(r.marks) AS total_marks
FROM Students s
JOIN Results r ON s.student_id = r.student_id
GROUP BY s.name;


SELECT c.course_name, COUNT(e.student_id) AS total_students
FROM Enrollments e
JOIN Courses c ON e.course_id = c.course_id
GROUP BY c.course_name;


SELECT s.name, r.marks
FROM Students s
JOIN Results r ON s.student_id = r.student_id
WHERE r.marks > (SELECT AVG(marks) FROM Results);


SELECT student_id,
       ROUND(AVG(
       CASE grade
       WHEN 'A' THEN 4
       WHEN 'B' THEN 3
       WHEN 'C' THEN 2
       WHEN 'D' THEN 1
       ELSE 0
       END
       ), 2) AS GPA
FROM Results
GROUP BY student_id;


SELECT s.name, c.course_name, r.grade
FROM Students s
JOIN Results r ON s.student_id = r.student_id
JOIN Courses c ON r.course_id = c.course_id
WHERE r.grade = 'A';


SELECT s.name, r.marks
FROM Students s
JOIN Results r ON s.student_id = r.student_id
WHERE r.marks < 50;


CREATE VIEW Student_Report AS
SELECT s.name, d.dept_name, c.course_name, r.marks, r.grade
FROM Students s
JOIN Dept_Info d ON s.dept_id = d.dept_id
JOIN Results r ON s.student_id = r.student_id
JOIN Courses c ON r.course_id = c.course_id;


SELECT * FROM Student_Report;

