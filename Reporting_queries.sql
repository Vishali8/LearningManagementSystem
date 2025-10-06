-- Top 5 Most Active Students (by modules completed)
SELECT TOP 5 s.StudentID, s.Name, COUNT(g.ModuleID) AS ModulesCompleted
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
JOIN Grades g ON e.EnrollmentID = g.EnrollmentID
GROUP BY s.StudentID, s.Name
ORDER BY ModulesCompleted DESC;

-- Most Enrolled Courses
SELECT TOP 5 c.Title, COUNT(e.EnrollmentID) AS EnrollmentCount
FROM Courses c
JOIN Enrollments e ON c.CourseID = e.CourseID
GROUP BY c.Title
ORDER BY EnrollmentCount DESC;

-- Course Completion Rate
SELECT c.Title,
       COUNT(DISTINCT e.StudentID) AS Enrolled,
       COUNT(DISTINCT CASE WHEN g.Grade IS NOT NULL THEN e.StudentID END) AS Completed,
       CAST(COUNT(DISTINCT CASE WHEN g.Grade IS NOT NULL THEN e.StudentID END) * 100.0 /
            COUNT(DISTINCT e.StudentID) AS DECIMAL(5,2)) AS CompletionRate
FROM Courses c
JOIN Enrollments e ON c.CourseID = e.CourseID
LEFT JOIN Grades g ON e.EnrollmentID = g.EnrollmentID
GROUP BY c.Title;

-- Instructor Performance
SELECT i.Name, AVG(g.Grade) AS AvgGrade
FROM Instructors i
JOIN Courses c ON i.InstructorID = c.InstructorID
JOIN Enrollments e ON c.CourseID = e.CourseID
JOIN Grades g ON e.EnrollmentID = g.EnrollmentID
GROUP BY i.Name
ORDER BY AvgGrade DESC;

-- Student Attendance Report
SELECT s.Name, m.Title, a.Date, a.Status
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
JOIN Attendance a ON e.EnrollmentID = a.EnrollmentID
JOIN Modules m ON a.ModuleID = m.ModuleID
WHERE s.StudentID = 1
ORDER BY a.Date;
