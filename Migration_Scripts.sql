-- Create Source Database
CREATE DATABASE SourceDB;
GO

USE SourceDB;
GO

-- Create Source Table
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100),
    Department VARCHAR(50),
    CGPA DECIMAL(3,2)
);
GO

-- Insert Source Data
INSERT INTO Students VALUES
(1, 'Darshan', 'Data Science', 8.9),
(2, 'Rahul', 'Computer Science', 8.5),
(3, 'Sneha', 'AI & ML', 9.1),
(4, 'Anjali', 'Information Science', 8.2),
(5, 'Kiran', 'Cyber Security', 8.8);
GO

-- Verify Source Data
SELECT * FROM Students;
GO

-- Create Destination Database
CREATE DATABASE DestinationDB;
GO

-- Create Destination Table
USE DestinationDB;
GO

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100),
    Department VARCHAR(50),
    CGPA DECIMAL(3,2)
);
GO

-- Migrate Data
INSERT INTO DestinationDB.dbo.Students
SELECT *
FROM SourceDB.dbo.Students;
GO

-- Verify Migrated Data
USE DestinationDB;
GO

SELECT * FROM Students;
GO

-- Integrity Check

-- Count Records in Source
SELECT COUNT(*) AS SourceCount
FROM SourceDB.dbo.Students;
GO

-- Count Records in Destination
SELECT COUNT(*) AS DestinationCount
FROM DestinationDB.dbo.Students;
GO

-- Compare Data
SELECT *
FROM SourceDB.dbo.Students

EXCEPT

SELECT *
FROM DestinationDB.dbo.Students;
GO

-- Additional Migration Validation
SELECT DISTINCT Department
FROM DestinationDB.dbo.Students;
GO