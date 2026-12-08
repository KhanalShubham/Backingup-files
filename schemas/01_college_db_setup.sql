-- ============================================================================
-- ST4004CMD: Working with Data
-- Schema 1: College Administration Database (college_db)
-- Designed for MySQL 8.0 / 8.4 Server & MySQL Workbench
-- ============================================================================

CREATE DATABASE IF NOT EXISTS college_db;
USE college_db;

-- ----------------------------------------------------------------------------
-- 1. Table: students (Parent Table)
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS attendance;
DROP TABLE IF EXISTS students;

CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    department VARCHAR(50) NOT NULL,
    gpa DECIMAL(3, 2) NULL,
    credits_completed INT NOT NULL DEFAULT 0,
    enrollment_date DATE NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ----------------------------------------------------------------------------
-- 2. Table: attendance (Child Table with Referential Integrity)
-- ----------------------------------------------------------------------------
CREATE TABLE attendance (
    attendance_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    attendance_date DATE NOT NULL,
    status ENUM('Present', 'Absent', 'Late') NOT NULL,
    CONSTRAINT fk_student_attendance
        FOREIGN KEY (student_id) REFERENCES students(student_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ----------------------------------------------------------------------------
-- 3. Seed Data: students
-- ----------------------------------------------------------------------------
INSERT INTO students (full_name, department, gpa, credits_completed, enrollment_date) VALUES
('Aarav Patel', 'Computing', 3.85, 60, '2023-09-01'),
('Rohit Sharma', 'Business', 3.20, 45, '2024-01-15'),
('Aayush Thapa', 'Computing', NULL, 15, '2024-09-01'),
('Suman Adhikari', 'Engineering', 2.95, 90, '2022-09-01'),
('Prabin Karki', 'Business', 3.40, 60, '2023-09-01'),
('Nischal Gurung', 'Computing', 3.60, 75, '2023-01-15');

-- ----------------------------------------------------------------------------
-- 4. Seed Data: attendance
-- Note: student_id 3 (Aayush Thapa) intentionally has no attendance records
-- for teaching LEFT JOIN and anti-join queries.
-- ----------------------------------------------------------------------------
INSERT INTO attendance (student_id, attendance_date, status) VALUES
(1, '2024-10-01', 'Present'),
(1, '2024-10-02', 'Present'),
(2, '2024-10-01', 'Late'),
(2, '2024-10-02', 'Absent'),
(4, '2024-10-01', 'Present'),
(5, '2024-10-01', 'Present'),
(6, '2024-10-01', 'Present');
