-- ============================================================
-- Student Professionalism Tracker (SPT)
-- Phase 2: Logical Design — Physical Implementation (MySQL)
-- COMP 267 Data Base Design
-- North Carolina A&T State University
-- ============================================================
-- This script creates the complete SPT relational schema
-- derived from the Phase 1 ER diagram.
-- ============================================================

-- Create and select the database
CREATE DATABASE IF NOT EXISTS StudentProfessionalismTracker;
USE StudentProfessionalismTracker;

-- ============================================================
-- Drop tables in reverse dependency order (for re-runnability)
-- ============================================================
DROP TABLE IF EXISTS Submission;
DROP TABLE IF EXISTS Attendance;
DROP TABLE IF EXISTS LectureSession;
DROP TABLE IF EXISTS LabSession;
DROP TABLE IF EXISTS ExamSession;
DROP TABLE IF EXISTS Assignment;
DROP TABLE IF EXISTS ClassSession;
DROP TABLE IF EXISTS Student;

-- ============================================================
-- TABLE 1: Student (Strong Entity)
-- ============================================================
-- Maps directly from the STUDENT entity in the ER diagram.
-- student_id is the primary key (R, U in the ER diagram).
-- email has a UNIQUE constraint (U in the ER diagram).
-- ============================================================

CREATE TABLE Student (
    student_id   CHAR(9)        NOT NULL,
    first_name   VARCHAR(50)    NOT NULL,
    last_name    VARCHAR(50)    NOT NULL,
    email        VARCHAR(100)   NOT NULL,
    major        VARCHAR(100)   NULL,
    enrollment_date DATE        NOT NULL,

    -- Primary Key
    CONSTRAINT pk_student
        PRIMARY KEY (student_id),

    -- Unique Constraints
    CONSTRAINT uq_student_email
        UNIQUE (email),

    -- Check Constraints (Business Rules)
    CONSTRAINT chk_student_id_format
        CHECK (student_id REGEXP '^950[0-9]{6}$')
);

-- ============================================================
-- TABLE 2: ClassSession (Strong Entity — Supertype)
-- ============================================================
-- Maps from the CLASS_SESSION supertype entity.
-- Contains only the shared attributes common to ALL session types.
-- session_type acts as the discriminator for IsA subtypes.
-- ============================================================

CREATE TABLE ClassSession (
    session_id    INT             NOT NULL AUTO_INCREMENT,
    session_date  DATE            NOT NULL,
    session_type  ENUM('Lecture', 'Lab', 'Exam')
                                  NOT NULL,
    topic         VARCHAR(200)    NULL,

    -- Primary Key
    CONSTRAINT pk_class_session
        PRIMARY KEY (session_id)
);

-- ============================================================
-- TABLE 3: LectureSession (Subtype of ClassSession)
-- ============================================================
-- Maps from the LectureSession subtype entity via IsA.
-- session_id is both the PK and an FK referencing ClassSession.
-- Contains only lecture-specific attributes.
-- ============================================================

CREATE TABLE LectureSession (
    session_id      INT             NOT NULL,
    lecture_format  VARCHAR(50)     NOT NULL,
    lecture_module  VARCHAR(100)    NOT NULL,
    slides_url      VARCHAR(500)    NULL,
    recording_url   VARCHAR(500)    NULL,

    -- Primary Key (same as FK — shared key with supertype)
    CONSTRAINT pk_lecture_session
        PRIMARY KEY (session_id),

    -- Foreign Key to supertype
    CONSTRAINT fk_lecture_session_class
        FOREIGN KEY (session_id)
        REFERENCES ClassSession(session_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- ============================================================
-- TABLE 4: LabSession (Subtype of ClassSession)
-- ============================================================
-- Maps from the LabSession subtype entity via IsA.
-- session_id is both the PK and an FK referencing ClassSession.
-- Contains only lab-specific attributes.
-- ============================================================

CREATE TABLE LabSession (
    session_id         INT            NOT NULL,
    lab_phase          VARCHAR(100)   NOT NULL,
    software_required  VARCHAR(200)   NOT NULL,

    -- Primary Key (shared key with supertype)
    CONSTRAINT pk_lab_session
        PRIMARY KEY (session_id),

    -- Foreign Key to supertype
    CONSTRAINT fk_lab_session_class
        FOREIGN KEY (session_id)
        REFERENCES ClassSession(session_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- ============================================================
-- TABLE 5: ExamSession (Subtype of ClassSession)
-- ============================================================
-- Maps from the ExamSession subtype entity via IsA.
-- session_id is both the PK and an FK referencing ClassSession.
-- Contains only exam-specific attributes.
-- ============================================================

CREATE TABLE ExamSession (
    session_id          INT            NOT NULL,
    exam_type           VARCHAR(50)    NOT NULL,
    duration            INT            NOT NULL,
    allowed_materials   VARCHAR(300)   NULL,

    -- Primary Key (shared key with supertype)
    CONSTRAINT pk_exam_session
        PRIMARY KEY (session_id),

    -- Foreign Key to supertype
    CONSTRAINT fk_exam_session_class
        FOREIGN KEY (session_id)
        REFERENCES ClassSession(session_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    -- Check Constraints
    CONSTRAINT chk_exam_duration_positive
        CHECK (duration > 0)
);

-- ============================================================
-- TABLE 6: Assignment (Strong Entity)
-- ============================================================
-- Maps directly from the ASSIGNMENT entity in the ER diagram.
-- max_points must be positive (business rule).
-- ============================================================

CREATE TABLE Assignment (
    assignment_id    INT             NOT NULL AUTO_INCREMENT,
    title            VARCHAR(200)    NOT NULL,
    description      TEXT            NULL,
    due_date         DATETIME        NOT NULL,
    max_points       DECIMAL(6,2)    NOT NULL,
    assignment_type  ENUM('Lab', 'Quiz', 'Project', 'Homework', 'Exam')
                                     NOT NULL,

    -- Primary Key
    CONSTRAINT pk_assignment
        PRIMARY KEY (assignment_id),

    -- Check Constraints (Business Rules)
    CONSTRAINT chk_max_points_positive
        CHECK (max_points > 0)
);

-- ============================================================
-- TABLE 7: Attendance (Associative / Weak Entity)
-- ============================================================
-- Maps from the ATTENDANCE associative entity.
-- Resolves the M:N between Student and ClassSession.
-- Composite unique constraint enforces: one record per
-- student per session (business rule).
-- ============================================================

CREATE TABLE Attendance (
    attendance_id  INT          NOT NULL AUTO_INCREMENT,
    student_id     CHAR(9)      NOT NULL,
    session_id     INT          NOT NULL,
    status         ENUM('Present', 'Absent', 'Late', 'Excused')
                                NOT NULL,
    arrival_time   TIME         NULL,
    notes          TEXT         NULL,

    -- Primary Key
    CONSTRAINT pk_attendance
        PRIMARY KEY (attendance_id),

    -- Unique Constraint (Business Rule: one record per student per session)
    CONSTRAINT uq_attendance_student_session
        UNIQUE (student_id, session_id),

    -- Foreign Keys (identifying relationships from ER diagram)
    CONSTRAINT fk_attendance_student
        FOREIGN KEY (student_id)
        REFERENCES Student(student_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_attendance_session
        FOREIGN KEY (session_id)
        REFERENCES ClassSession(session_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- ============================================================
-- TABLE 8: Submission (Associative / Weak Entity)
-- ============================================================
-- Maps from the SUBMISSION associative entity.
-- Resolves the M:N between Student and Assignment.
-- Composite unique constraint enforces: one submission per
-- student per assignment (business rule).
-- ============================================================

CREATE TABLE Submission (
    submission_id   INT            NOT NULL AUTO_INCREMENT,
    student_id      CHAR(9)        NOT NULL,
    assignment_id   INT            NOT NULL,
    submitted_at    DATETIME       NOT NULL,
    points_earned   DECIMAL(6,2)   NULL,
    status          ENUM('Pending', 'Submitted', 'Late', 'Graded', 'Missing')
                                   NOT NULL DEFAULT 'Pending',
    late_penalty    DECIMAL(6,2)   NULL,

    -- Primary Key
    CONSTRAINT pk_submission
        PRIMARY KEY (submission_id),

    -- Unique Constraint (Business Rule: one submission per student per assignment)
    CONSTRAINT uq_submission_student_assignment
        UNIQUE (student_id, assignment_id),

    -- Foreign Keys (identifying relationships from ER diagram)
    CONSTRAINT fk_submission_student
        FOREIGN KEY (student_id)
        REFERENCES Student(student_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_submission_assignment
        FOREIGN KEY (assignment_id)
        REFERENCES Assignment(assignment_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    -- Check Constraints
    CONSTRAINT chk_points_earned_non_negative
        CHECK (points_earned IS NULL OR points_earned >= 0),

    CONSTRAINT chk_late_penalty_non_negative
        CHECK (late_penalty IS NULL OR late_penalty >= 0)
);
/*
-- ============================================================
-- INDEXES (Performance Optimization) NB: DON"T WORRY ABOUT THIS AS WE WOULD DISCUSS LATER IN THE SEMESTER
-- ============================================================
-- These indexes support common query patterns for the SPT.

-- Attendance lookups by student or session
CREATE INDEX idx_attendance_student  ON Attendance(student_id);
CREATE INDEX idx_attendance_session  ON Attendance(session_id);
CREATE INDEX idx_attendance_status   ON Attendance(status);

-- Submission lookups by student or assignment
CREATE INDEX idx_submission_student    ON Submission(student_id);
CREATE INDEX idx_submission_assignment ON Submission(assignment_id);
CREATE INDEX idx_submission_status     ON Submission(status);

-- Assignment lookups by due date and type
CREATE INDEX idx_assignment_due_date ON Assignment(due_date);
CREATE INDEX idx_assignment_type     ON Assignment(assignment_type);

-- ClassSession lookups by date and type
CREATE INDEX idx_session_date ON ClassSession(session_date);
CREATE INDEX idx_session_type ON ClassSession(session_type);

-- Student lookups by name
CREATE INDEX idx_student_name ON Student(last_name, first_name);
*/
-- ============================================================
-- VERIFICATION QUERIES
-- ============================================================
-- Run these after creation to confirm the schema is correct.

-- Show all tables created
SHOW TABLES;

-- Verify table structures
DESCRIBE Student;
DESCRIBE ClassSession;
DESCRIBE LectureSession;
DESCRIBE LabSession;
DESCRIBE ExamSession;
DESCRIBE Assignment;
DESCRIBE Attendance;
DESCRIBE Submission;

-- ============================================================
-- END OF SCHEMA
-- ============================================================
