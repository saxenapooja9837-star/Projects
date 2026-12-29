CREATE DATABASE StudentManagementDB;

USE StudentManagementDB;

CREATE TABLE Students
(
    StudentID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50),
    Gender VARCHAR(10),
    DOB DATE,
    Email VARCHAR(100) UNIQUE,
    Phone VARCHAR(15),
    City VARCHAR(50),
    AdmissionDate DATE
);

CREATE TABLE Courses
(
    CourseID INT IDENTITY(1,1) PRIMARY KEY,
    CourseName VARCHAR(100) NOT NULL,
    DurationMonths INT,
    CourseFee DECIMAL(10,2)
);

CREATE TABLE Enrollments
(
    EnrollmentID INT IDENTITY(1,1) PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE,
    Status VARCHAR(20),

    FOREIGN KEY (StudentID)
    REFERENCES Students(StudentID),

    FOREIGN KEY (CourseID)
    REFERENCES Courses(CourseID)
);

CREATE TABLE Payments
(
    PaymentID INT IDENTITY(1,1) PRIMARY KEY,
    StudentID INT,
    Amount DECIMAL(10,2),
    PaymentDate DATE,
    PaymentMode VARCHAR(30),
    PaymentStatus VARCHAR(20),

    FOREIGN KEY (StudentID)
    REFERENCES Students(StudentID)
);

CREATE TABLE Attendance
(
    AttendanceID INT IDENTITY(1,1) PRIMARY KEY,
    StudentID INT,
    AttendanceDate DATE,
    AttendanceStatus VARCHAR(20),

    FOREIGN KEY (StudentID)
    REFERENCES Students(StudentID)
);

CREATE TABLE Exams
(
    ExamID INT IDENTITY(1,1) PRIMARY KEY,
    CourseID INT,
    ExamName VARCHAR(100),
    ExamDate DATE,
    TotalMarks INT,

    FOREIGN KEY (CourseID)
    REFERENCES Courses(CourseID)
);

CREATE TABLE Results
(
    ResultID INT IDENTITY(1,1) PRIMARY KEY,
    StudentID INT,
    ExamID INT,
    ObtainedMarks DECIMAL(6,2),
    Grade VARCHAR(5),

    FOREIGN KEY (StudentID)
    REFERENCES Students(StudentID),

    FOREIGN KEY (ExamID)
    REFERENCES Exams(ExamID)
);

INSERT INTO Students
(FirstName, LastName, Gender, DOB, Email, Phone, City, AdmissionDate)
VALUES
('Rahul', 'Sharma', 'Male', '2003-05-12', 'rahul@gmail.com', '9876500001', 'Delhi', '2024-06-10'),
('Priya', 'Verma', 'Female', '2004-02-18', 'priya@gmail.com', '9876500002', 'Mumbai', '2024-06-12'),
('Amit', 'Kumar', 'Male', '2002-11-25', 'amit@gmail.com', '9876500003', 'Delhi', '2024-06-15'),
('Neha', 'Singh', 'Female', '2003-08-09', 'neha@gmail.com', '9876500004', 'Jaipur', '2024-06-18'),
('Rohit', 'Gupta', 'Male', '2004-01-20', 'rohit@gmail.com', '9876500005', 'Lucknow', '2024-06-20'),
('Anjali', 'Mehta', 'Female', '2003-04-15', 'anjali@gmail.com', '9876500006', 'Mumbai', '2024-06-22'),
('Vikas', 'Yadav', 'Male', '2002-09-30', 'vikas@gmail.com', '9876500007', 'Delhi', '2024-06-25'),
('Sneha', 'Joshi', 'Female', '2004-07-11', 'sneha@gmail.com', '9876500008', 'Jaipur', '2024-06-28'),
('Karan', 'Malhotra', 'Male', '2003-12-05', 'karan@gmail.com', '9876500009', 'Pune', '2024-07-01'),
('Pooja', 'Agarwal', 'Female', '2002-06-22', 'pooja@gmail.com', '9876500010', 'Delhi', '2024-07-05'),
('Arjun', 'Reddy', 'Male', '2003-03-14', 'arjun@gmail.com', '9876500011', 'Hyderabad', '2024-07-08'),
('Kavita', 'Patel', 'Female', '2004-10-19', 'kavita@gmail.com', '9876500012', 'Ahmedabad', '2024-07-10'),
('Sahil', 'Khan', 'Male', '2002-12-28', 'sahil@gmail.com', '9876500013', 'Bhopal', '2024-07-12'),
('Riya', 'Chauhan', 'Female', '2003-09-17', 'riya@gmail.com', '9876500014', 'Dehradun', '2024-07-15'),
('Manish', 'Thakur', 'Male', '2004-05-08', 'manish@gmail.com', '9876500015', 'Pune', '2024-07-18');

INSERT INTO Courses
(CourseName, DurationMonths, CourseFee)
VALUES
('Data Analytics', 6, 25000),
('Python Programming', 4, 18000),
('SQL Development', 3, 12000),
('Web Development', 8, 35000),
('Java Programming', 6, 28000);

INSERT INTO Enrollments
(StudentID, CourseID, EnrollmentDate, Status)
VALUES
(1, 1, '2024-06-10', 'Active'),
(2, 1, '2024-06-12', 'Active'),
(3, 2, '2024-06-15', 'Active'),
(4, 3, '2024-06-18', 'Active'),
(5, 1, '2024-06-20', 'Completed'),
(6, 4, '2024-06-22', 'Active'),
(7, 2, '2024-06-25', 'Active'),
(8, 3, '2024-06-28', 'Active'),
(9, 5, '2024-07-01', 'Active'),
(10, 1, '2024-07-05', 'Active'),
(11, 4, '2024-07-08', 'Completed'),
(12, 5, '2024-07-10', 'Active'),
(13, 2, '2024-07-12', 'Active'),
(14, 3, '2024-07-15', 'Active'),
(15, 4, '2024-07-18', 'Active');

INSERT INTO Payments
(StudentID, Amount, PaymentDate, PaymentMode, PaymentStatus)
VALUES
(1, 25000, '2024-06-15', 'Online', 'Paid'),
(2, 15000, '2024-06-16', 'Cash', 'Partial'),
(3, 18000, '2024-06-20', 'Online', 'Paid'),
(4, 12000, '2024-06-22', 'UPI', 'Paid'),
(5, 25000, '2024-06-25', 'Cash', 'Paid'),
(6, 20000, '2024-06-28', 'Online', 'Partial'),
(7, 10000, '2024-07-01', 'UPI', 'Partial'),
(8, 12000, '2024-07-03', 'Online', 'Paid'),
(9, 28000, '2024-07-05', 'Cash', 'Paid'),
(10, 25000, '2024-07-08', 'UPI', 'Paid'),
(11, 35000, '2024-07-10', 'Online', 'Paid'),
(12, 14000, '2024-07-12', 'Cash', 'Partial'),
(13, 18000, '2024-07-15', 'Online', 'Paid'),
(14, 12000, '2024-07-18', 'UPI', 'Paid'),
(15, 20000, '2024-07-20', 'Online', 'Partial'),
(1, 5000, '2024-07-15', 'UPI', 'Paid'),
(2, 5000, '2024-07-20', 'Online', 'Partial'),
(6, 5000, '2024-07-25', 'UPI', 'Partial'),
(7, 8000, '2024-07-28', 'Online', 'Partial'),
(12, 5000, '2024-08-01', 'UPI', 'Partial');

INSERT INTO Attendance
(StudentID, AttendanceDate, AttendanceStatus)
VALUES
(1, '2024-08-01', 'Present'),
(2, '2024-08-01', 'Present'),
(3, '2024-08-01', 'Absent'),
(4, '2024-08-01', 'Present'),
(5, '2024-08-01', 'Present'),
(6, '2024-08-01', 'Absent'),
(7, '2024-08-01', 'Present'),
(8, '2024-08-01', 'Present'),
(9, '2024-08-01', 'Present'),
(10, '2024-08-01', 'Absent'),
(11, '2024-08-01', 'Present'),
(12, '2024-08-01', 'Present'),
(13, '2024-08-01', 'Absent'),
(14, '2024-08-01', 'Present'),
(15, '2024-08-01', 'Present'),

(1, '2024-08-02', 'Present'),
(2, '2024-08-02', 'Absent'),
(3, '2024-08-02', 'Present'),
(4, '2024-08-02', 'Present'),
(5, '2024-08-02', 'Absent'),
(6, '2024-08-02', 'Present'),
(7, '2024-08-02', 'Present'),
(8, '2024-08-02', 'Absent'),
(9, '2024-08-02', 'Present'),
(10, '2024-08-02', 'Present'),
(11, '2024-08-02', 'Present'),
(12, '2024-08-02', 'Absent'),
(13, '2024-08-02', 'Present'),
(14, '2024-08-02', 'Present'),
(15, '2024-08-02', 'Absent');

INSERT INTO Exams
(CourseID, ExamName, ExamDate, TotalMarks)
VALUES
(1, 'Data Analytics Final Exam', '2024-09-10', 100),
(2, 'Python Final Exam', '2024-09-12', 100),
(3, 'SQL Final Exam', '2024-09-14', 100),
(4, 'Web Development Final Exam', '2024-09-16', 100),
(5, 'Java Final Exam', '2024-09-18', 100);

INSERT INTO Results
(StudentID, ExamID, ObtainedMarks, Grade)
VALUES
(1, 1, 92, 'A+'),
(2, 1, 85, 'A'),
(5, 1, 78, 'B'),
(10, 1, 95, 'A+'),

(3, 2, 88, 'A'),
(7, 2, 76, 'B'),
(13, 2, 91, 'A+'),

(4, 3, 82, 'A'),
(8, 3, 69, 'C'),
(14, 3, 94, 'A+'),

(6, 4, 89, 'A'),
(11, 4, 96, 'A+'),
(15, 4, 73, 'B'),

(9, 5, 90, 'A+'),
(12, 5, 81, 'A');

SELECT * FROM Students;
SELECT * FROM Courses;
SELECT * FROM Payments;
SELECT * FROM Attendance;
SELECT * FROM Exams;
SELECT * FROM Results;

SELECT 'Students' AS TableName, COUNT(*) AS TotalRecords
FROM Students

UNION ALL

SELECT 'Courses', COUNT(*) FROM Courses

UNION ALL

SELECT 'Enrollments', COUNT(*) FROM Enrollments

UNION ALL

SELECT 'Payments', COUNT(*) FROM Payments

UNION ALL

SELECT 'Attendance', COUNT(*) FROM Attendance

UNION ALL

SELECT 'Exams', COUNT(*) FROM Exams

UNION ALL

SELECT 'Results', COUNT(*) FROM Results;

--find only student name, email aur city.
select FirstName,Email,city from students;

--find students where live in delhi
select studentId from students where city='delhi';

--find female students
select* from students where gender='Female';

--find student's unique city
select distinct city from students;

--order by 
select * from students order by FirstName asc;

--display latest admission student
select * from students order by AdmissionDate DESC;

--display 3 top student
select top 3* from students;

--find top 3 expensive courses
select top 3 * from Courses order by CourseFee DESC;

-- find courses which fees between 15,000 to 30,000.
select * from courses where coursefee between 15000 and 30000; 

--find total number of students
select count(*) as TotalStudent from students;

-- Count male and female students.
select gender ,count(*) as TotalStudent from students group by gender;

--Find total number of courses.
select count(*) as TotalCourses from courses;

--Find average course fee.
select avg(CourseFee) as AverageFee from courses;

--Find highest course fee.
select max(CourseFee) as HighestFees from courses;

--Find lowest course fee.
select min(CourseFee) as LowestFees from courses;

--Calculate total fee collected.
select sum(amount) as Totalcollection from payments;

--Find total students in each city.
select city,count(*) as TotalStudent from students group by city;

--Find total payments made by each student.
SELECT StudentID, SUM(Amount) AS TotalPaid FROM Payments GROUP BY StudentID;

--Find student-wise attendance count.
SELECT
    Students.FirstName,
    COUNT(*) AS TotalClasses,
    SUM(CASE
        WHEN Attendance.AttendanceStatus = 'Present'
        THEN 1 ELSE 0
    END) AS PresentDays
FROM Students
INNER JOIN Attendance
ON Students.StudentID = Attendance.StudentID
GROUP BY Students.FirstName;

--Calculate attendance percentage of each student.
SELECT
    Students.StudentID,
    Students.FirstName,
    COUNT(*) AS TotalClasses,
    SUM(CASE
        WHEN Attendance.AttendanceStatus = 'Present'
        THEN 1 ELSE 0
    END) AS PresentDays,
    CAST(
        100.0 * SUM(CASE
            WHEN Attendance.AttendanceStatus = 'Present'
            THEN 1 ELSE 0
        END) / COUNT(*) AS DECIMAL(5,2)
    ) AS AttendancePercentage
FROM Students
INNER JOIN Attendance
ON Students.StudentID = Attendance.StudentID
GROUP BY Students.StudentID, Students.FirstName
ORDER BY AttendancePercentage DESC;

--Find students having attendance below 75%.
SELECT
    Students.StudentID,
    Students.FirstName,
    CAST(
        100.0 * SUM(CASE
            WHEN Attendance.AttendanceStatus = 'Present'
            THEN 1 ELSE 0
        END) / COUNT(*) AS DECIMAL(5,2)
    ) AS AttendancePercentage
FROM Students
INNER JOIN Attendance
ON Students.StudentID = Attendance.StudentID
GROUP BY Students.StudentID, Students.FirstName
HAVING
    100.0 * SUM(CASE
        WHEN Attendance.AttendanceStatus = 'Present'
        THEN 1 ELSE 0
    END) / COUNT(*) < 75;

--Find the highest marks in each exam.
SELECT
    Exams.ExamName,
    MAX(Results.ObtainedMarks) AS HighestMarks
FROM Exams
INNER JOIN Results
ON Exams.ExamID = Results.ExamID
GROUP BY Exams.ExamName;

-- Find students who scored more than 85 marks.
SELECT
    Students.FirstName,
    Results.ObtainedMarks,
    Results.Grade
FROM Students
INNER JOIN Results
ON Students.StudentID = Results.StudentID
WHERE Results.ObtainedMarks > 85;


--Calculate average marks in each exam.
SELECT
    Exams.ExamName,
    AVG(Results.ObtainedMarks) AS AverageMarks
FROM Exams
INNER JOIN Results
ON Exams.ExamID = Results.ExamID
GROUP BY Exams.ExamName;

-- Find the top 5 students based on marks.
SELECT TOP 5
    Students.FirstName,
    Results.ObtainedMarks,
    Results.Grade
FROM Students
INNER JOIN Results
ON Students.StudentID = Results.StudentID
ORDER BY Results.ObtainedMarks DESC;

-- Rank students based on their exam marks.
SELECT
    Students.FirstName,
    Results.ObtainedMarks,
    RANK() OVER (
        ORDER BY Results.ObtainedMarks DESC
    ) AS StudentRank
FROM Students
INNER JOIN Results
ON Students.StudentID = Results.StudentID;

-- Find the second-highest marks.
SELECT MAX(ObtainedMarks) AS SecondHighestMarks
FROM Results
WHERE ObtainedMarks < (
    SELECT MAX(ObtainedMarks)
    FROM Results
);

-- Find course-wise average student performance.
SELECT
    Courses.CourseName,
    AVG(Results.ObtainedMarks) AS AverageMarks
FROM Courses
INNER JOIN Exams
ON Courses.CourseID = Exams.CourseID
INNER JOIN Results
ON Exams.ExamID = Results.ExamID
GROUP BY Courses.CourseName
ORDER BY AverageMarks DESC;

-- Find students who have not appeared in any exam.
SELECT
    Students.StudentID,
    Students.FirstName
FROM Students
LEFT JOIN Results
ON Students.StudentID = Results.StudentID
WHERE Results.ResultID IS NULL;


--Use CTE to find students scoring above average marks.
WITH AverageMarks AS
(
    SELECT AVG(ObtainedMarks) AS AvgMarks
    FROM Results
)
SELECT
    Students.FirstName,
    Results.ObtainedMarks
FROM Students
INNER JOIN Results
ON Students.StudentID = Results.StudentID
CROSS JOIN AverageMarks
WHERE Results.ObtainedMarks > AverageMarks.AvgMarks;

-- Create a View for Student Performance.
CREATE VIEW StudentsPerformance AS
SELECT
    Students.StudentID,
    Students.FirstName,
    Students.LastName,
    Exams.ExamName,
    Results.ObtainedMarks,
    Results.Grade
FROM Students
INNER JOIN Results
ON Students.StudentID = Results.StudentID
INNER JOIN Exams
ON Results.ExamID = Exams.ExamID;


--Access to View :
SELECT * FROM StudentPerformance;