CREATE VIEW performance_dashboard AS
SELECT 
    s.roll_no,
    s.full_name,
    s.course,
    ROUND(AVG(e.marks_scored),2) AS avg_score,
    ROUND((a.lectures_attended / a.total_lectures) * 100, 2) AS attendance_percentage,
    CASE 
        WHEN AVG(e.marks_scored) >= 85 AND (a.lectures_attended / a.total_lectures)*100 >= 90 THEN 'Outstanding'
        WHEN AVG(e.marks_scored) >= 70 THEN 'Good'
        WHEN AVG(e.marks_scored) >= 60 THEN 'Average'
        ELSE 'Needs Attention'
    END AS performance_level
FROM student_info s
JOIN exam_results e ON s.roll_no = e.roll_no
JOIN attendance_record a ON s.roll_no = a.roll_no
GROUP BY s.roll_no;

