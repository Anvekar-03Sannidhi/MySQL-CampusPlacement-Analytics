USE campus_placement;

-- 1. View all students in descending CGPA order.
SELECT * FROM students ORDER BY cgpa DESC;

-- 2. Find students eligible for each job opening.
SELECT s.full_name, s.cgpa, j.role_title, c.company_name
FROM students AS s
JOIN job_openings AS j ON s.cgpa >= j.minimum_cgpa
JOIN companies AS c ON c.company_id = j.company_id
ORDER BY c.company_name, j.role_title, s.cgpa DESC;

-- 3. List every application with student, role, company and status.
SELECT a.application_id, s.full_name, c.company_name, j.role_title,
       a.application_status, a.applied_on
FROM applications a
JOIN students s ON s.student_id = a.student_id
JOIN job_openings j ON j.job_id = a.job_id
JOIN companies c ON c.company_id = j.company_id
ORDER BY a.applied_on;

-- 4. Count applications by status.
SELECT application_status, COUNT(*) AS total_applications
FROM applications
GROUP BY application_status
ORDER BY total_applications DESC;

-- 5. Department-wise student count and average CGPA.
SELECT department, COUNT(*) AS student_count, ROUND(AVG(cgpa), 2) AS average_cgpa
FROM students
GROUP BY department
ORDER BY average_cgpa DESC;

-- 6. Companies with at least 3 applications.
SELECT c.company_name, COUNT(*) AS application_count
FROM companies c
JOIN job_openings j ON j.company_id = c.company_id
JOIN applications a ON a.job_id = j.job_id
GROUP BY c.company_id, c.company_name
HAVING COUNT(*) >= 3;

-- 7. Students who have been selected at least once.
SELECT DISTINCT s.student_id, s.full_name, s.department
FROM students s
JOIN applications a ON a.student_id = s.student_id
WHERE a.application_status = 'Selected';

-- 8. Students who have not applied to any job.
SELECT s.student_id, s.full_name
FROM students s
LEFT JOIN applications a ON a.student_id = s.student_id
WHERE a.application_id IS NULL;

-- 9. Highest package offered by each company.
SELECT c.company_name, MAX(j.package_lpa) AS highest_package_lpa
FROM companies c
JOIN job_openings j ON j.company_id = c.company_id
GROUP BY c.company_id, c.company_name;

-- 10. Students whose CGPA is above the overall average.
SELECT full_name, department, cgpa
FROM students
WHERE cgpa > (SELECT AVG(cgpa) FROM students)
ORDER BY cgpa DESC;

-- 11. Count selected students per company.
SELECT c.company_name,
       SUM(a.application_status = 'Selected') AS selected_count
FROM companies c
LEFT JOIN job_openings j ON j.company_id = c.company_id
LEFT JOIN applications a ON a.job_id = j.job_id
GROUP BY c.company_id, c.company_name
ORDER BY selected_count DESC;

-- 12. Calculate selection rate per company (selected applications / all applications).
SELECT c.company_name,
       COUNT(a.application_id) AS total_applications,
       SUM(a.application_status = 'Selected') AS selected_applications,
       ROUND(100.0 * SUM(a.application_status = 'Selected') /
             NULLIF(COUNT(a.application_id), 0), 2) AS selection_rate_percent
FROM companies c
LEFT JOIN job_openings j ON j.company_id = c.company_id
LEFT JOIN applications a ON a.job_id = j.job_id
GROUP BY c.company_id, c.company_name
ORDER BY selection_rate_percent DESC;

-- 13. Create a reusable view of each student's application counts.
CREATE OR REPLACE VIEW v_student_application_summary AS
SELECT s.student_id, s.full_name, s.department,
       COUNT(a.application_id) AS total_applications,
       SUM(a.application_status = 'Selected') AS selections
FROM students s
LEFT JOIN applications a ON a.student_id = s.student_id
GROUP BY s.student_id, s.full_name, s.department;

SELECT * FROM v_student_application_summary ORDER BY selections DESC, total_applications DESC;

-- 14. Create a company-wise placement summary view.
CREATE OR REPLACE VIEW v_company_placement_summary AS
SELECT c.company_id, c.company_name,
       COUNT(a.application_id) AS total_applications,
       SUM(a.application_status = 'Selected') AS selected_applications
FROM companies c
LEFT JOIN job_openings j ON j.company_id = c.company_id
LEFT JOIN applications a ON a.job_id = j.job_id
GROUP BY c.company_id, c.company_name;

SELECT * FROM v_company_placement_summary ORDER BY selected_applications DESC;

-- 15. Demonstrate UPDATE and transaction safety.
-- Run this separately if you want to test transaction rollback:
-- START TRANSACTION;
-- UPDATE applications SET application_status = 'Shortlisted'
-- WHERE application_id = 5;
-- SELECT * FROM applications WHERE application_id = 5;
-- ROLLBACK;
-- The original status is restored after ROLLBACK.

-- 16. Inspect an execution plan and compare index usage.
EXPLAIN
SELECT * FROM applications
WHERE application_status = 'Selected';

-- 17. Find students eligible for the highest-paying full-time role.
SELECT s.full_name, s.cgpa, j.role_title, j.package_lpa
FROM students s
JOIN job_openings j ON s.cgpa >= j.minimum_cgpa
WHERE j.job_type = 'Full-time'
  AND j.package_lpa = (
      SELECT MAX(package_lpa)
      FROM job_openings
      WHERE job_type = 'Full-time'
  );

-- 18. Find students who applied to more than one company.
SELECT s.full_name, COUNT(DISTINCT j.company_id) AS companies_applied
FROM students s
JOIN applications a ON a.student_id = s.student_id
JOIN job_openings j ON j.job_id = a.job_id
GROUP BY s.student_id, s.full_name
HAVING COUNT(DISTINCT j.company_id) > 1;
