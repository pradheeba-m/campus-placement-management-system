# Database Design – Campus Placement Management System

## 1. Overview

The Campus Placement Management System uses PostgreSQL as its relational database.

The database is designed to manage student profiles, company information, job opportunities, applications, skills, and branch eligibility.

**Database:** `campus_placement_db`  
**DBMS:** PostgreSQL 17

## 2. Database Tables

The database consists of eight tables:

1. `users`
2. `students`
3. `companies`
4. `jobs`
5. `applications`
6. `skills`
7. `student_skills`
8. `job_branches`

## 3. Table Structure

### 3.1 users

Stores user account and authentication information.

| Column | Data Type | Constraints |
|---|---|---|
| user_id | BIGINT | Primary Key, Identity |
| email | VARCHAR(255) | UNIQUE, NOT NULL |
| password_hash | VARCHAR(255) | NOT NULL |
| role | VARCHAR(20) | NOT NULL, CHECK |
| created_at | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP |

Allowed roles: `STUDENT`, `RECRUITER`, `ADMIN`.

### 3.2 students

Stores student profile and academic information.

| Column | Data Type | Constraints |
|---|---|---|
| student_id | BIGINT | Primary Key, Identity |
| user_id | BIGINT | Foreign Key, UNIQUE, NOT NULL |
| registration_number | VARCHAR(20) | UNIQUE, NOT NULL |
| full_name | VARCHAR(100) | NOT NULL |
| branch | VARCHAR(50) | NOT NULL |
| cgpa | NUMERIC(3,2) | CHECK (0–10) |
| graduation_year | SMALLINT | NOT NULL |
| active_backlogs | INTEGER | DEFAULT 0, CHECK (>= 0) |

Each student profile is associated with one user account.

### 3.3 companies

Stores company information.

| Column | Data Type | Constraints |
|---|---|---|
| company_id | BIGINT | Primary Key, Identity |
| company_name | VARCHAR(150) | UNIQUE, NOT NULL |
| website | VARCHAR(255) | — |
| description | TEXT | — |
| created_at | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP |

### 3.4 jobs

Stores job and internship opportunities posted by companies.

| Column | Data Type | Constraints |
|---|---|---|
| job_id | BIGINT | Primary Key, Identity |
| company_id | BIGINT | Foreign Key, NOT NULL |
| job_title | VARCHAR(150) | NOT NULL |
| job_description | TEXT | — |
| job_type | VARCHAR(30) | — |
| minimum_cgpa | NUMERIC(3,2) | CHECK (0–10) |
| application_deadline | DATE | — |
| created_at | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP |

Each job belongs to one company. A company can post multiple jobs.

### 3.5 applications

Stores student applications for jobs.

| Column | Data Type | Constraints |
|---|---|---|
| application_id | BIGINT | Primary Key, Identity |
| student_id | BIGINT | Foreign Key, NOT NULL |
| job_id | BIGINT | Foreign Key, NOT NULL |
| application_date | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP |
| status | VARCHAR(30) | DEFAULT 'APPLIED', CHECK |

Allowed application statuses:

- APPLIED
- UNDER_REVIEW
- SHORTLISTED
- REJECTED
- SELECTED

A composite UNIQUE constraint on `(student_id, job_id)` prevents a student from applying to the same job more than once.

### 3.6 skills

Stores the skills available in the system.

| Column | Data Type | Constraints |
|---|---|---|
| skill_id | BIGINT | Primary Key, Identity |
| skill_name | VARCHAR(100) | UNIQUE, NOT NULL |

### 3.7 student_skills

Junction table connecting students and skills.

| Column | Data Type | Constraints |
|---|---|---|
| student_id | BIGINT | Foreign Key, Composite Primary Key |
| skill_id | BIGINT | Foreign Key, Composite Primary Key |

The composite primary key `(student_id, skill_id)` prevents duplicate student-skill associations.

### 3.8 job_branches

Stores the academic branches eligible for each job.

| Column | Data Type | Constraints |
|---|---|---|
| job_id | BIGINT | Foreign Key, Composite Primary Key |
| branch_name | VARCHAR(50) | Composite Primary Key |

The composite primary key `(job_id, branch_name)` prevents duplicate branch entries for the same job.

## 4. Database Relationships

### One-to-One

**users ↔ students**

- `students.user_id` references `users.user_id`.
- The UNIQUE constraint on `students.user_id` ensures one student profile per user account.

### One-to-Many

**companies → jobs**

- `jobs.company_id` references `companies.company_id`.
- Multiple jobs can belong to the same company.

### Many-to-Many

**students ↔ jobs**

- Implemented through the `applications` table.
- A student can apply to multiple jobs.
- A job can receive applications from multiple students.

**students ↔ skills**

- Implemented through the `student_skills` table.

**jobs ↔ branches**

- Implemented through the `job_branches` table.

## 5. Database Constraints

The database uses the following constraints to maintain data integrity:

- **PRIMARY KEY:** Uniquely identifies each record.
- **FOREIGN KEY:** Maintains relationships between tables.
- **UNIQUE:** Prevents duplicate values or combinations.
- **NOT NULL:** Ensures required fields contain values.
- **CHECK:** Enforces valid values and ranges.
- **DEFAULT:** Automatically assigns predefined values when applicable.

## 6. Technology

- Database: PostgreSQL 17
- Database management tool: pgAdmin 4
- Backend planned: Java, Spring Boot
- Frontend planned: React

## 7. Current Implementation Status

- [x] Created PostgreSQL database.
- [x] Created all eight tables.
- [x] Implemented primary and foreign keys.
- [x] Implemented UNIQUE and CHECK constraints.
- [x] Tested one-to-one, one-to-many, and many-to-many relationships.
- [x] Tested SQL JOIN operations.
- [ ] Integrate database with Spring Boot backend.
