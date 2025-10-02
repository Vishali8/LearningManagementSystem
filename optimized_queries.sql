-- Courses a student is enrolled in
SELECT c.Title
FROM Courses c
JOIN Enrollments e ON c.CourseID = e.CourseID
WHERE e.StudentID = 1;

-- Student's grade for a module
SELECT g.Grade
FROM Grades g
JOIN Modules m ON g.ModuleID = m.ModuleID
WHERE g.EnrollmentID = 1 AND m.ModuleID = 1;

-- Attendance record
SELECT a.Date, a.Status
FROM Attendance a
WHERE a.EnrollmentID = 1;

-- Indexes for optimization
CREATE INDEX idx_student_course ON Enrollments(StudentID, CourseID);
CREATE INDEX idx_module_course ON Modules(CourseID);
CREATE INDEX idx_attendance_status ON Attendance(Status);
