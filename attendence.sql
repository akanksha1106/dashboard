INSERT INTO student_info (full_name, course, semester) VALUES
('Amit Sharma', 'Computer Science', 5),
('Sneha Patel', 'Electronics', 5),
('Ravi Kumar', 'Information Technology', 4),
('Priya Das', 'Computer Science', 5),
('Anil Mehta', 'Mechanical', 4);
INSERT INTO exam_results (roll_no, subject_name, marks_scored, max_marks) VALUES
(1, 'DBMS', 82, 100),
(1, 'AI', 79, 100),
(2, 'DBMS', 91, 100),
(2, 'AI', 86, 100),
(3, 'DBMS', 66, 100),
(3, 'AI', 74, 100),
(4, 'DBMS', 95, 100),
(4, 'AI', 89, 100),
(5, 'DBMS', 58, 100),
(5, 'AI', 64, 100);

INSERT INTO attendance_record (roll_no, total_lectures, lectures_attended) VALUES
(1, 60, 54),
(2, 60, 57),
(3, 60, 46),
(4, 60, 56),
(5, 60, 39);


SELECT 
    s.name,
    s.department,
    ROUND(AVG(m.marks_obtained),2) AS avg_marks
FROM students s
JOIN marks m ON s.student_id = m.student_id
GROUP BY s.student_id;


SELECT 
    s.name,
    s.department,
    ROUND((a.attended_classes / a.total_classes) * 100, 2) AS attendance_percent
FROM students s
JOIN attendance a ON s.student_id = a.student_id;

SELECT 
    s.name,
    s.department,
    ROUND(AVG(m.marks_obtained),2) AS avg_marks,
    ROUND((a.attended_classes / a.total_classes) * 100, 2) AS attendance_percent,
    CASE 
        WHEN AVG(m.marks_obtained) >= 85 AND (a.attended_classes / a.total_classes)*100 >= 90 THEN 'Excellent'
        WHEN AVG(m.marks_obtained) >= 70 THEN 'Good'
        WHEN AVG(m.marks_obtained) >= 60 THEN 'Average'
        ELSE 'Needs Improvement'
    END AS performance_category
FROM students s
JOIN marks m ON s.student_id = m.student_id
JOIN attendance a ON s.student_id = a.student_id
GROUP BY s.student_id;


