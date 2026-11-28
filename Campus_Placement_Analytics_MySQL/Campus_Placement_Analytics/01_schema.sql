-- Campus Placement Analytics System
-- MySQL 8.0+
CREATE DATABASE IF NOT EXISTS campus_placement;
USE campus_placement;

DROP VIEW IF EXISTS v_student_application_summary;
DROP VIEW IF EXISTS v_company_placement_summary;
DROP TABLE IF EXISTS applications;
DROP TABLE IF EXISTS job_openings;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS students;

CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    department VARCHAR(60) NOT NULL,
    graduation_year YEAR NOT NULL,
    cgpa DECIMAL(3,2) NOT NULL CHECK (cgpa BETWEEN 0 AND 10)
);

CREATE TABLE companies (
    company_id INT PRIMARY KEY AUTO_INCREMENT,
    company_name VARCHAR(100) NOT NULL UNIQUE,
    industry VARCHAR(80),
    location VARCHAR(80)
);

CREATE TABLE job_openings (
    job_id INT PRIMARY KEY AUTO_INCREMENT,
    company_id INT NOT NULL,
    role_title VARCHAR(100) NOT NULL,
    minimum_cgpa DECIMAL(3,2) NOT NULL DEFAULT 0 CHECK (minimum_cgpa BETWEEN 0 AND 10),
    package_lpa DECIMAL(6,2) NOT NULL CHECK (package_lpa > 0),
    job_type ENUM('Full-time', 'Internship') NOT NULL DEFAULT 'Full-time',
    FOREIGN KEY (company_id) REFERENCES companies(company_id)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE TABLE applications (
    application_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    job_id INT NOT NULL,
    applied_on DATE NOT NULL,
    application_status ENUM('Applied', 'Shortlisted', 'Interview', 'Selected', 'Rejected')
        NOT NULL DEFAULT 'Applied',
    FOREIGN KEY (student_id) REFERENCES students(student_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (job_id) REFERENCES job_openings(job_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    UNIQUE (student_id, job_id)
);

-- Indexes for common filtering and joining operations.
CREATE INDEX idx_students_department ON students(department);
CREATE INDEX idx_jobs_company ON job_openings(company_id);
CREATE INDEX idx_applications_status ON applications(application_status);
CREATE INDEX idx_applications_job_status ON applications(job_id, application_status);
