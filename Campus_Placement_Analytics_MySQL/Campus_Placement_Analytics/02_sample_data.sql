USE campus_placement;

INSERT INTO students (full_name, email, department, graduation_year, cgpa) VALUES
('Aarav Sharma', 'aarav.sharma@example.com', 'CSE', 2027, 8.70),
('Diya Nair', 'diya.nair@example.com', 'CSE', 2027, 9.10),
('Rohan Patil', 'rohan.patil@example.com', 'ISE', 2027, 7.80),
('Meera Iyer', 'meera.iyer@example.com', 'ECE', 2027, 8.40),
('Kabir Rao', 'kabir.rao@example.com', 'CSE', 2027, 7.20),
('Ananya Das', 'ananya.das@example.com', 'AIML', 2027, 9.30),
('Ishaan Kulkarni', 'ishaan.k@example.com', 'ISE', 2027, 8.00),
('Sara Khan', 'sara.khan@example.com', 'ECE', 2027, 7.60),
('Vikram Joshi', 'vikram.j@example.com', 'CSE', 2027, 8.20),
('Neha Menon', 'neha.menon@example.com', 'AIML', 2027, 8.90),
('Aditya Rao', 'aditya.rao@example.com', 'ME', 2027, 7.40),
('Tara Shah', 'tara.shah@example.com', 'CSE', 2027, 9.00);

INSERT INTO companies (company_name, industry, location) VALUES
('Cognizant', 'IT Services', 'Bengaluru'),
('Infosys', 'IT Services', 'Mysuru'),
('TCS', 'IT Services', 'Bengaluru'),
('Wipro', 'IT Services', 'Bengaluru'),
('TechNova', 'Software Product', 'Hyderabad');

INSERT INTO job_openings (company_id, role_title, minimum_cgpa, package_lpa, job_type) VALUES
(1, 'Programmer Analyst Trainee', 7.00, 4.00, 'Full-time'),
(1, 'GenC Pro', 8.00, 6.50, 'Full-time'),
(2, 'Systems Engineer', 6.50, 3.60, 'Full-time'),
(3, 'Assistant System Engineer', 6.00, 3.80, 'Full-time'),
(4, 'Project Engineer', 7.00, 4.50, 'Full-time'),
(5, 'Backend Developer Intern', 8.00, 0.35, 'Internship'),
(5, 'Junior Backend Developer', 8.50, 8.00, 'Full-time');

INSERT INTO applications (student_id, job_id, applied_on, application_status) VALUES
(1, 1, '2026-10-01', 'Selected'),
(2, 1, '2026-10-01', 'Interview'),
(3, 1, '2026-10-02', 'Rejected'),
(4, 1, '2026-10-02', 'Shortlisted'),
(5, 1, '2026-10-03', 'Applied'),
(6, 2, '2026-10-04', 'Selected'),
(2, 2, '2026-10-04', 'Selected'),
(10, 2, '2026-10-04', 'Interview'),
(12, 2, '2026-10-05', 'Shortlisted'),
(1, 3, '2026-10-06', 'Selected'),
(3, 3, '2026-10-06', 'Interview'),
(7, 3, '2026-10-07', 'Rejected'),
(4, 4, '2026-10-08', 'Selected'),
(8, 4, '2026-10-08', 'Applied'),
(9, 4, '2026-10-09', 'Shortlisted'),
(5, 5, '2026-10-10', 'Rejected'),
(7, 5, '2026-10-10', 'Interview'),
(11, 5, '2026-10-11', 'Applied'),
(6, 6, '2026-10-12', 'Selected'),
(10, 6, '2026-10-12', 'Interview'),
(12, 6, '2026-10-13', 'Shortlisted'),
(2, 7, '2026-10-14', 'Selected'),
(6, 7, '2026-10-14', 'Selected'),
(10, 7, '2026-10-15', 'Interview'),
(9, 7, '2026-10-15', 'Rejected');
