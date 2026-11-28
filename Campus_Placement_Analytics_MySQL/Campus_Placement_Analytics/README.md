# Campus Placement Analytics System

A beginner-friendly relational database project built with **MySQL 8.0**. It models students, recruiting companies, job openings, and applications, then uses SQL queries to generate placement insights.

## Features

- Relational schema with primary keys, foreign keys, unique constraints, and check constraints
- Sample data for students, companies, job openings, and applications
- Multi-table JOIN queries
- Aggregations using COUNT, AVG, MAX, SUM, GROUP BY, and HAVING
- Subqueries and LEFT JOIN queries
- Reusable SQL views
- Indexes and EXPLAIN for basic query optimization
- Transaction example using START TRANSACTION and ROLLBACK

## Database design

- `students`: student profile, department, graduation year, CGPA
- `companies`: recruiting company details
- `job_openings`: role, minimum CGPA, package, job type
- `applications`: student-to-job applications and application status

Relationship overview:

- One company can have many job openings.
- One job opening can have many applications.
- One student can submit many applications.
- A student can apply to a particular job only once.

## Requirements

- MySQL Server 8.0 or later
- MySQL Workbench (recommended) or MySQL command-line client

## Setup instructions

1. Install MySQL Server and MySQL Workbench.
2. Open MySQL Workbench and connect to your local MySQL server.
3. Open `01_schema.sql`, execute the entire script (lightning icon). This creates the `campus_placement` database and its tables.
4. Open `02_sample_data.sql` and execute it to insert sample records.
5. Open `03_analysis_queries.sql` and execute the queries. You can run the whole script or select and execute individual queries.
6. Run `SELECT * FROM students;` and `SELECT * FROM applications;` to verify that the data was inserted.

> The schema script drops and recreates the project's tables. Do not rerun it after adding data you want to keep.

## Example questions answered by the project

1. Which students have been selected?
2. What is the average CGPA in each department?
3. Which companies received at least three applications?
4. What is the selection rate for each company?
5. Which students have not applied for any job?
6. Which students are eligible for the highest-paying full-time role?

## Suggested GitHub repository description

A MySQL project for managing campus placement data and generating insights using joins, aggregate functions, subqueries, views, indexes, and transactions.

## Scope and limitations

This is a SQL/database project using fictional sample records. It is not connected to a real college placement portal and does not contain real student or recruiter information.
