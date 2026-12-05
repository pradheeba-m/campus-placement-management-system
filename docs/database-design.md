# Database Design

## Project
Campus Placement Management System

## 1. Project Objective
To develop a system that manages student profiles, company recruitment opportunities, job eligibility, and student applications.

## 2. Planned Database Tables

| Table | Purpose |
|---|---|
| users | Stores login credentials and user roles |
| students | Stores student academic information |
| companies | Stores company information |
| jobs | Stores job opportunities |
| applications | Stores student job applications |
| skills | Stores available skills |
| student_skills | Maps students to their skills |
| job_branches | Stores eligible branches for each job |

## 3. Users Table

| Column | Data Type | Constraint |
|---|---|---|
| user_id | BIGINT | Primary Key |
| email | VARCHAR(255) | UNIQUE, NOT NULL |
| password_hash | VARCHAR(255) | NOT NULL |
| role | VARCHAR(20) | NOT NULL |
| created_at | TIMESTAMP | Default CURRENT_TIMESTAMP |

## 4. Students Table — Proposed Design

| Column | Data Type | Constraint |
|---|---|---|
| student_id | BIGINT | Primary Key |
| user_id | BIGINT | Foreign Key, UNIQUE |
| registration_number | VARCHAR(20) | UNIQUE, NOT NULL |
| full_name | VARCHAR(100) | NOT NULL |
| branch | VARCHAR(50) | NOT NULL |
| cgpa | NUMERIC(3,2) | Between 0 and 10 |
| graduation_year | SMALLINT | NOT NULL |
| active_backlogs | INTEGER | Default 0, non-negative |

## 5. Relationships

- One user account can have at most one student profile.
- One company can post multiple jobs.
- One student can apply to multiple jobs.
- One job can receive applications from multiple students.
- One student can possess multiple skills.
- One job can allow multiple eligible branches.
