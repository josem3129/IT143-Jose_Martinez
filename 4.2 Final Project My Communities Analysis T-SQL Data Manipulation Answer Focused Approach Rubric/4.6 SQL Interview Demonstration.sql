SELECT student_id, school_year, AVG(gpa) AS avGPA
FROM dbo.gpa_history
WHERE is_required = 1
GROUP BY student_id, school_year
HAVING AVG(gpa) >= 3.5
ORDER BY student_id ASC;