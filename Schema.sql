CREATE DATABASE LMS;
USE LMS;
-- table creation for Learning Management System
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL,
    Email NVARCHAR(100) UNIQUE NOT NULL,
    DOB DATE,
    Gender CHAR(1) CHECK (Gender IN ('M', 'F'))
);

CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL,
    Email NVARCHAR(100) UNIQUE NOT NULL,
    Department NVARCHAR(100)
);

CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    Title NVARCHAR(100) NOT NULL,
    Description NVARCHAR(255),
    InstructorID INT FOREIGN KEY REFERENCES Instructors(InstructorID)
);

CREATE TABLE Modules (
    ModuleID INT PRIMARY KEY,
    Title NVARCHAR(100),
    CourseID INT FOREIGN KEY REFERENCES Courses(CourseID),
    SequenceNumber INT
);

CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT FOREIGN KEY REFERENCES Students(StudentID),
    CourseID INT FOREIGN KEY REFERENCES Courses(CourseID),
    EnrollmentDate DATE
);

CREATE TABLE Grades (
    GradeID INT PRIMARY KEY,
    EnrollmentID INT FOREIGN KEY REFERENCES Enrollments(EnrollmentID),
    ModuleID INT FOREIGN KEY REFERENCES Modules(ModuleID),
    Grade DECIMAL(5,2)
);

CREATE TABLE Attendance (
    AttendanceID INT PRIMARY KEY,
    EnrollmentID INT FOREIGN KEY REFERENCES Enrollments(EnrollmentID),
    ModuleID INT FOREIGN KEY REFERENCES Modules(ModuleID),
    Date DATE,
    Status NVARCHAR(10) CHECK (Status IN ('Present', 'Absent'))
);