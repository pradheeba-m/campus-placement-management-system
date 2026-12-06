
-- =====================================================
-- CAMPUS PLACEMENT MANAGEMENT SYSTEM
-- Database Schema
-- PostgreSQL 17
-- =====================================================

-- 1. USERS TABLE
-- Stores login and account information

CREATE TABLE users (
    user_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    role VARCHAR(20) NOT NULL
        CHECK (role IN ('STUDENT', 'RECRUITER', 'ADMIN')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- 2. STUDENTS TABLE
-- Stores student academic and profile information

CREATE TABLE students (
    student_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    user_id BIGINT UNIQUE NOT NULL,
    registration_number VARCHAR(20) UNIQUE NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    branch VARCHAR(50) NOT NULL,
    cgpa NUMERIC(3,2) CHECK (cgpa >= 0 AND cgpa <= 10),
    graduation_year SMALLINT NOT NULL,
    active_backlogs INTEGER DEFAULT 0 CHECK (active_backlogs >= 0),

    CONSTRAINT fk_student_user
        FOREIGN KEY (user_id)
        REFERENCES users(user_id)
);


-- 3. COMPANIES TABLE
-- Stores company information

CREATE TABLE companies (
    company_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    company_name VARCHAR(150) UNIQUE NOT NULL,
    website VARCHAR(255),
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- 4. JOBS TABLE
-- Stores job and internship opportunities

CREATE TABLE jobs (
    job_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    company_id BIGINT NOT NULL,
    job_title VARCHAR(150) NOT NULL,
    job_description TEXT,
    job_type VARCHAR(30),
    minimum_cgpa NUMERIC(3,2)
        CHECK (minimum_cgpa >= 0 AND minimum_cgpa <= 10),
    application_deadline DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_job_company
        FOREIGN KEY (company_id)
        REFERENCES companies(company_id)
);


-- 5. APPLICATIONS TABLE
-- Connects students with jobs they apply for

CREATE TABLE applications (
    application_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_id BIGINT NOT NULL,
    job_id BIGINT NOT NULL,
    application_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(30) DEFAULT 'APPLIED'
        CHECK (status IN (
            'APPLIED',
            'UNDER_REVIEW',
            'SHORTLISTED',
            'REJECTED',
            'SELECTED'
        )),

    CONSTRAINT fk_application_student
        FOREIGN KEY (student_id)
        REFERENCES students(student_id),

    CONSTRAINT fk_application_job
        FOREIGN KEY (job_id)
        REFERENCES jobs(job_id),

    CONSTRAINT uq_student_job
        UNIQUE (student_id, job_id)
);


-- 6. SKILLS TABLE
-- Stores available skills

CREATE TABLE skills (
    skill_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    skill_name VARCHAR(100) UNIQUE NOT NULL
);


-- 7. STUDENT_SKILLS TABLE
-- Connects students with their skills

CREATE TABLE student_skills (
    student_id BIGINT NOT NULL,
    skill_id BIGINT NOT NULL,

    PRIMARY KEY (student_id, skill_id),

    CONSTRAINT fk_student_skill_student
        FOREIGN KEY (student_id)
        REFERENCES students(student_id),

    CONSTRAINT fk_student_skill_skill
        FOREIGN KEY (skill_id)
        REFERENCES skills(skill_id)
);


-- 8. JOB_BRANCHES TABLE
-- Stores eligible academic branches for each job

CREATE TABLE job_branches (
    job_id BIGINT NOT NULL,
    branch_name VARCHAR(50) NOT NULL,

    PRIMARY KEY (job_id, branch_name),

    CONSTRAINT fk_job_branch_job
        FOREIGN KEY (job_id)
        REFERENCES jobs(job_id)
);


-- =====================================================
-- END OF DATABASE SCHEMA
-- =====================================================
