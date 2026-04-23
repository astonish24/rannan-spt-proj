-- ============================================================
-- Student Professionalism Tracker (SPT)
-- Phase 2: Comprehensive Sample Data Insertions
-- COMP 267 Data Base Design
-- North Carolina A&T State University
-- ============================================================
-- Run AFTER spt_logical_design.sql has been executed.
-- All data is realistic and internally consistent.
-- ============================================================

USE StudentProfessionalismTracker;

-- ============================================================
-- SECTION 1: Student
-- ============================================================
-- 10 students with valid 950xxxxxx IDs, unique emails,
-- mix of declared/undeclared majors, various enrollment dates.
-- ============================================================

INSERT INTO Student (student_id, first_name, last_name, email, major, enrollment_date) VALUES
('950100001', 'Aaliyah',   'Washington', 'awashington@aggies.ncat.edu',  'Computer Science',          '2022-08-22'),
('950100002', 'Marcus',    'Thompson',   'mthompson@aggies.ncat.edu',    'Computer Science',          '2022-08-22'),
('950100003', 'Destiny',   'Robinson',   'drobinson@aggies.ncat.edu',    'Information Technology',    '2022-08-22'),
('950100004', 'Jordan',    'Harris',     'jharris@aggies.ncat.edu',      'Computer Science',          '2023-01-09'),
('950100005', 'Brianna',   'Jackson',    'bjackson@aggies.ncat.edu',     'Computer Engineering',      '2022-08-22'),
('950100006', 'Elijah',    'Williams',   'ewilliams@aggies.ncat.edu',    'Data Science',              '2023-01-09'),
('950100007', 'Imani',     'Davis',      'idavis@aggies.ncat.edu',       'Information Technology',    '2022-08-22'),
('950100008', 'Caleb',     'Martinez',   'cmartinez@aggies.ncat.edu',    NULL,                        '2023-08-21'),
('950100009', 'Zoe',       'Anderson',   'zanderson@aggies.ncat.edu',    'Computer Science',          '2023-08-21'),
('950100010', 'Darius',    'Taylor',     'dtaylor@aggies.ncat.edu',      'Data Science',              '2023-01-09');


-- ============================================================
-- SECTION 2: ClassSession (Supertype)
-- ============================================================
-- 12 sessions: 5 Lectures, 4 Labs, 3 Exams.
-- session_id is AUTO_INCREMENT (1–12).
-- ============================================================

INSERT INTO ClassSession (session_date, session_type, topic) VALUES
-- Lectures (session_id 1–5)
('2024-01-15', 'Lecture', 'Introduction to Database Design'),
('2024-01-22', 'Lecture', 'Entity-Relationship Modeling'),
('2024-01-29', 'Lecture', 'Relational Model & Mapping Rules'),
('2024-02-05', 'Lecture', 'Normalization: 1NF, 2NF, 3NF'),
('2024-02-19', 'Lecture', 'SQL Fundamentals: DDL & DML'),

-- Labs (session_id 6–9)
('2024-01-24', 'Lab',     'MySQL Workbench Setup & First Schema'),
('2024-01-31', 'Lab',     'ER Diagram Drawing in draw.io'),
('2024-02-07', 'Lab',     'Phase 1: ER Diagram Peer Review'),
('2024-02-21', 'Lab',     'Phase 2: SQL DDL Implementation'),

-- Exams (session_id 10–12)
('2024-02-12', 'Exam',    'Quiz 1: ER Modeling'),
('2024-03-04', 'Exam',    'Midterm Exam'),
('2024-04-22', 'Exam',    'Final Exam');


-- ============================================================
-- SECTION 3: LectureSession (Subtype)
-- ============================================================
-- One row per Lecture session (session_ids 1–5).
-- ============================================================

INSERT INTO LectureSession (session_id, lecture_format, lecture_module, slides_url, recording_url) VALUES
(1, 'In-Person',  'Module 1: Foundations',        'https://canvas.ncat.edu/slides/lec01.pdf',  'https://panopto.ncat.edu/rec/lec01'),
(2, 'In-Person',  'Module 2: ER Modeling',         'https://canvas.ncat.edu/slides/lec02.pdf',  'https://panopto.ncat.edu/rec/lec02'),
(3, 'In-Person',  'Module 3: Relational Mapping',  'https://canvas.ncat.edu/slides/lec03.pdf',  'https://panopto.ncat.edu/rec/lec03'),
(4, 'Hybrid',     'Module 4: Normalization',       'https://canvas.ncat.edu/slides/lec04.pdf',  NULL),
(5, 'In-Person',  'Module 5: SQL Basics',          'https://canvas.ncat.edu/slides/lec05.pdf',  'https://panopto.ncat.edu/rec/lec05');


-- ============================================================
-- SECTION 4: LabSession (Subtype)
-- ============================================================
-- One row per Lab session (session_ids 6–9).
-- ============================================================

INSERT INTO LabSession (session_id, lab_phase, software_required) VALUES
(6, 'Setup & Orientation',    'MySQL Workbench 8.0, MySQL Community Server 8.0'),
(7, 'Phase 1 - Conceptual',   'draw.io (diagrams.net), Google Chrome'),
(8, 'Phase 1 - Review',       'draw.io, Zoom (peer review breakout rooms)'),
(9, 'Phase 2 - Logical',      'MySQL Workbench 8.0, VS Code, GitHub');


-- ============================================================
-- SECTION 5: ExamSession (Subtype)
-- ============================================================
-- One row per Exam session (session_ids 10–12).
-- ============================================================

INSERT INTO ExamSession (session_id, exam_type, duration, allowed_materials) VALUES
(10, 'Quiz',     20,  NULL),
(11, 'Midterm',  75,  'One handwritten note card (3x5 in), no electronic devices'),
(12, 'Final',    120, 'One double-sided handwritten cheat sheet, no electronic devices');


-- ============================================================
-- SECTION 6: Assignment
-- ============================================================
-- 8 assignments: mix of Homework, Lab, Quiz, Project, Exam types.
-- assignment_id is AUTO_INCREMENT (1–8).
-- ============================================================

INSERT INTO Assignment (title, description, due_date, max_points, assignment_type) VALUES
('HW1: ER Diagram Terminology',
 'Define and illustrate the key components of an ER diagram: entities, attributes, relationships, cardinality.',
 '2024-01-21 23:59:00', 20.00, 'Homework'),

('Lab 1: MySQL Setup & First Table',
 'Install MySQL Workbench, connect to the class server, and create a Student table with at least 5 columns.',
 '2024-01-28 23:59:00', 30.00, 'Lab'),

('HW2: Map ER Diagram to Relations',
 'Convert the provided ER diagram into a full relational schema with primary keys, foreign keys, and constraints.',
 '2024-02-04 23:59:00', 25.00, 'Homework'),

('Quiz 1: ER Modeling',
 'In-class quiz covering ER diagram components, ISA hierarchies, and cardinality notation.',
 '2024-02-12 10:45:00', 20.00, 'Quiz'),

('Phase 1: ER Diagram (Conceptual Design)',
 'Group project — design a complete ER diagram for the Student Professionalism Tracker including all entities, attributes, relationships, and business rules.',
 '2024-02-09 23:59:00', 50.00, 'Project'),

('Lab 2: Phase 2 SQL DDL',
 'Implement the relational schema from Phase 1 in MySQL. Script must be re-runnable and include all constraints.',
 '2024-02-25 23:59:00', 40.00, 'Lab'),

('Midterm Exam',
 'Covers Modules 1–5: ER modeling, relational mapping, normalization, and SQL DDL.',
 '2024-03-04 11:00:00', 100.00, 'Exam'),

('Phase 2: Logical Design Document',
 'Group project — produce the full logical design document and SQL script for the SPT database.',
 '2024-03-10 23:59:00', 75.00, 'Project');


-- ============================================================
-- SECTION 7: Attendance
-- ============================================================
-- Every student has an attendance record for each session.
-- 10 students × 12 sessions = 120 rows.
-- Statuses are realistic: most Present, some Absent/Late/Excused.
-- arrival_time is only populated for Late statuses.
-- ============================================================

INSERT INTO Attendance (student_id, session_id, status, arrival_time, notes) VALUES

-- ── Session 1: Lecture – Introduction to Database Design ──────────────────
('950100001', 1,  'Present', NULL,       NULL),
('950100002', 1,  'Present', NULL,       NULL),
('950100003', 1,  'Present', NULL,       NULL),
('950100004', 1,  'Absent',  NULL,       'No communication received'),
('950100005', 1,  'Present', NULL,       NULL),
('950100006', 1,  'Late',    '09:18:00', 'Arrived 18 minutes late'),
('950100007', 1,  'Present', NULL,       NULL),
('950100008', 1,  'Present', NULL,       NULL),
('950100009', 1,  'Present', NULL,       NULL),
('950100010', 1,  'Present', NULL,       NULL),

-- ── Session 2: Lecture – Entity-Relationship Modeling ─────────────────────
('950100001', 2,  'Present', NULL,       NULL),
('950100002', 2,  'Late',    '09:12:00', 'Parking issue reported'),
('950100003', 2,  'Present', NULL,       NULL),
('950100004', 2,  'Present', NULL,       NULL),
('950100005', 2,  'Present', NULL,       NULL),
('950100006', 2,  'Present', NULL,       NULL),
('950100007', 2,  'Excused', NULL,       'Medical appointment – documentation submitted'),
('950100008', 2,  'Present', NULL,       NULL),
('950100009', 2,  'Absent',  NULL,       NULL),
('950100010', 2,  'Present', NULL,       NULL),

-- ── Session 3: Lecture – Relational Model & Mapping Rules ─────────────────
('950100001', 3,  'Present', NULL,       NULL),
('950100002', 3,  'Present', NULL,       NULL),
('950100003', 3,  'Late',    '09:22:00', 'Bus delay'),
('950100004', 3,  'Present', NULL,       NULL),
('950100005', 3,  'Present', NULL,       NULL),
('950100006', 3,  'Present', NULL,       NULL),
('950100007', 3,  'Present', NULL,       NULL),
('950100008', 3,  'Absent',  NULL,       NULL),
('950100009', 3,  'Present', NULL,       NULL),
('950100010', 3,  'Present', NULL,       NULL),

-- ── Session 4: Lecture – Normalization ────────────────────────────────────
('950100001', 4,  'Present', NULL,       NULL),
('950100002', 4,  'Present', NULL,       NULL),
('950100003', 4,  'Present', NULL,       NULL),
('950100004', 4,  'Present', NULL,       NULL),
('950100005', 4,  'Absent',  NULL,       'Illness – no documentation'),
('950100006', 4,  'Present', NULL,       NULL),
('950100007', 4,  'Present', NULL,       NULL),
('950100008', 4,  'Present', NULL,       NULL),
('950100009', 4,  'Late',    '09:08:00', 'Arrived 8 minutes late'),
('950100010', 4,  'Present', NULL,       NULL),

-- ── Session 5: Lecture – SQL Fundamentals ─────────────────────────────────
('950100001', 5,  'Present', NULL,       NULL),
('950100002', 5,  'Present', NULL,       NULL),
('950100003', 5,  'Present', NULL,       NULL),
('950100004', 5,  'Present', NULL,       NULL),
('950100005', 5,  'Present', NULL,       NULL),
('950100006', 5,  'Present', NULL,       NULL),
('950100007', 5,  'Late',    '09:15:00', 'Prior class ran over'),
('950100008', 5,  'Present', NULL,       NULL),
('950100009', 5,  'Present', NULL,       NULL),
('950100010', 5,  'Absent',  NULL,       NULL),

-- ── Session 6: Lab – MySQL Workbench Setup ────────────────────────────────
('950100001', 6,  'Present', NULL,       NULL),
('950100002', 6,  'Present', NULL,       NULL),
('950100003', 6,  'Present', NULL,       NULL),
('950100004', 6,  'Excused', NULL,       'Family emergency – documentation provided'),
('950100005', 6,  'Present', NULL,       NULL),
('950100006', 6,  'Present', NULL,       NULL),
('950100007', 6,  'Present', NULL,       NULL),
('950100008', 6,  'Late',    '14:10:00', 'Arrived 10 minutes late'),
('950100009', 6,  'Present', NULL,       NULL),
('950100010', 6,  'Present', NULL,       NULL),

-- ── Session 7: Lab – ER Diagram Drawing ──────────────────────────────────
('950100001', 7,  'Present', NULL,       NULL),
('950100002', 7,  'Present', NULL,       NULL),
('950100003', 7,  'Present', NULL,       NULL),
('950100004', 7,  'Present', NULL,       NULL),
('950100005', 7,  'Present', NULL,       NULL),
('950100006', 7,  'Absent',  NULL,       NULL),
('950100007', 7,  'Present', NULL,       NULL),
('950100008', 7,  'Present', NULL,       NULL),
('950100009', 7,  'Late',    '14:05:00', 'Arrived 5 minutes late'),
('950100010', 7,  'Present', NULL,       NULL),

-- ── Session 8: Lab – Phase 1 Peer Review ─────────────────────────────────
('950100001', 8,  'Present', NULL,       NULL),
('950100002', 8,  'Present', NULL,       NULL),
('950100003', 8,  'Late',    '14:20:00', 'Reported difficulty finding parking'),
('950100004', 8,  'Present', NULL,       NULL),
('950100005', 8,  'Present', NULL,       NULL),
('950100006', 8,  'Present', NULL,       NULL),
('950100007', 8,  'Present', NULL,       NULL),
('950100008', 8,  'Absent',  NULL,       'Second unexcused absence'),
('950100009', 8,  'Present', NULL,       NULL),
('950100010', 8,  'Present', NULL,       NULL),

-- ── Session 9: Lab – Phase 2 SQL DDL ─────────────────────────────────────
('950100001', 9,  'Present', NULL,       NULL),
('950100002', 9,  'Present', NULL,       NULL),
('950100003', 9,  'Present', NULL,       NULL),
('950100004', 9,  'Present', NULL,       NULL),
('950100005', 9,  'Present', NULL,       NULL),
('950100006', 9,  'Present', NULL,       NULL),
('950100007', 9,  'Present', NULL,       NULL),
('950100008', 9,  'Present', NULL,       NULL),
('950100009', 9,  'Present', NULL,       NULL),
('950100010', 9,  'Late',    '14:12:00', 'Arrived 12 minutes late'),

-- ── Session 10: Exam – Quiz 1 ─────────────────────────────────────────────
('950100001', 10, 'Present', NULL,       NULL),
('950100002', 10, 'Present', NULL,       NULL),
('950100003', 10, 'Present', NULL,       NULL),
('950100004', 10, 'Present', NULL,       NULL),
('950100005', 10, 'Present', NULL,       NULL),
('950100006', 10, 'Present', NULL,       NULL),
('950100007', 10, 'Present', NULL,       NULL),
('950100008', 10, 'Absent',  NULL,       'Third unexcused absence – instructor notified'),
('950100009', 10, 'Present', NULL,       NULL),
('950100010', 10, 'Present', NULL,       NULL),

-- ── Session 11: Exam – Midterm ────────────────────────────────────────────
('950100001', 11, 'Present', NULL,       NULL),
('950100002', 11, 'Present', NULL,       NULL),
('950100003', 11, 'Present', NULL,       NULL),
('950100004', 11, 'Present', NULL,       NULL),
('950100005', 11, 'Excused', NULL,       'Documented illness – makeup scheduled'),
('950100006', 11, 'Present', NULL,       NULL),
('950100007', 11, 'Present', NULL,       NULL),
('950100008', 11, 'Present', NULL,       NULL),
('950100009', 11, 'Present', NULL,       NULL),
('950100010', 11, 'Present', NULL,       NULL),

-- ── Session 12: Exam – Final ──────────────────────────────────────────────
('950100001', 12, 'Present', NULL,       NULL),
('950100002', 12, 'Present', NULL,       NULL),
('950100003', 12, 'Present', NULL,       NULL),
('950100004', 12, 'Present', NULL,       NULL),
('950100005', 12, 'Present', NULL,       NULL),
('950100006', 12, 'Present', NULL,       NULL),
('950100007', 12, 'Present', NULL,       NULL),
('950100008', 12, 'Present', NULL,       NULL),
('950100009', 12, 'Present', NULL,       NULL),
('950100010', 12, 'Present', NULL,       NULL);


-- ============================================================
-- SECTION 8: Submission
-- ============================================================
-- Every student has a submission record for each assignment.
-- 10 students × 8 assignments = 80 rows.
-- Statuses cover the full lifecycle:
--   Graded   = graded with points_earned populated
--   Late     = submitted after due_date, late_penalty applied
--   Missing  = never submitted (points_earned NULL)
--   Pending  = submitted but not yet graded
-- ============================================================

INSERT INTO Submission (student_id, assignment_id, submitted_at, points_earned, status, late_penalty) VALUES

-- ═══════════════════════════════════════════════════════════
-- ASSIGNMENT 1: HW1 – ER Diagram Terminology (max: 20 pts)
-- ═══════════════════════════════════════════════════════════
('950100001', 1, '2024-01-21 20:14:00', 19.00, 'Graded',  NULL),
('950100002', 1, '2024-01-21 22:47:00', 17.50, 'Graded',  NULL),
('950100003', 1, '2024-01-21 18:30:00', 20.00, 'Graded',  NULL),
('950100004', 1, '2024-01-22 09:05:00', 14.00, 'Graded',  2.00),   -- 1 day late, -2 pts
('950100005', 1, '2024-01-21 23:15:00', 18.50, 'Graded',  NULL),
('950100006', 1, '2024-01-21 21:00:00', 16.00, 'Graded',  NULL),
('950100007', 1, '2024-01-21 19:45:00', 17.00, 'Graded',  NULL),
('950100008', 1, '2024-01-23 11:00:00', 10.00, 'Graded',  4.00),   -- 2 days late, -4 pts
('950100009', 1, '2024-01-21 22:00:00', 18.00, 'Graded',  NULL),
('950100010', 1, '2024-01-21 17:55:00', 19.50, 'Graded',  NULL),

-- ═══════════════════════════════════════════════════════════
-- ASSIGNMENT 2: Lab 1 – MySQL Setup (max: 30 pts)
-- ═══════════════════════════════════════════════════════════
('950100001', 2, '2024-01-28 21:30:00', 29.00, 'Graded',  NULL),
('950100002', 2, '2024-01-28 23:00:00', 26.00, 'Graded',  NULL),
('950100003', 2, '2024-01-27 16:00:00', 30.00, 'Graded',  NULL),
('950100004', 2, '2024-01-29 10:00:00', 21.00, 'Graded',  3.00),   -- late
('950100005', 2, '2024-01-28 20:00:00', 28.00, 'Graded',  NULL),
('950100006', 2, '2024-01-28 22:30:00', 24.00, 'Graded',  NULL),
('950100007', 2, '2024-01-28 19:00:00', 27.50, 'Graded',  NULL),
('950100008', 2, '2024-01-28 23:50:00', 15.00, 'Graded',  NULL),   -- submitted barely on time but partial credit
('950100009', 2, '2024-01-28 22:00:00', 28.50, 'Graded',  NULL),
('950100010', 2, '2024-01-28 18:00:00', 30.00, 'Graded',  NULL),

-- ═══════════════════════════════════════════════════════════
-- ASSIGNMENT 3: HW2 – Map ER Diagram to Relations (max: 25 pts)
-- ═══════════════════════════════════════════════════════════
('950100001', 3, '2024-02-04 20:00:00', 23.50, 'Graded',  NULL),
('950100002', 3, '2024-02-04 22:00:00', 21.00, 'Graded',  NULL),
('950100003', 3, '2024-02-04 21:30:00', 25.00, 'Graded',  NULL),
('950100004', 3, '2024-02-04 19:00:00', 20.00, 'Graded',  NULL),
('950100005', 3, '2024-02-05 08:00:00', 18.00, 'Graded',  2.50),   -- late
('950100006', 3, '2024-02-04 23:00:00', 22.00, 'Graded',  NULL),
('950100007', 3, '2024-02-04 20:30:00', 24.00, 'Graded',  NULL),
('950100008', 3, '2024-02-06 12:00:00',  NULL, 'Missing', NULL),   -- never submitted
('950100009', 3, '2024-02-04 17:45:00', 23.00, 'Graded',  NULL),
('950100010', 3, '2024-02-04 16:00:00', 25.00, 'Graded',  NULL),

-- ═══════════════════════════════════════════════════════════
-- ASSIGNMENT 4: Quiz 1 – ER Modeling (max: 20 pts, in-class)
-- ═══════════════════════════════════════════════════════════
('950100001', 4, '2024-02-12 10:45:00', 18.00, 'Graded',  NULL),
('950100002', 4, '2024-02-12 10:45:00', 15.00, 'Graded',  NULL),
('950100003', 4, '2024-02-12 10:45:00', 20.00, 'Graded',  NULL),
('950100004', 4, '2024-02-12 10:45:00', 17.00, 'Graded',  NULL),
('950100005', 4, '2024-02-12 10:45:00', 16.00, 'Graded',  NULL),
('950100006', 4, '2024-02-12 10:45:00', 14.00, 'Graded',  NULL),
('950100007', 4, '2024-02-12 10:45:00', 19.00, 'Graded',  NULL),
('950100008', 4, '2024-02-12 10:45:00',  NULL, 'Missing', NULL),   -- was absent (see session 10)
('950100009', 4, '2024-02-12 10:45:00', 18.50, 'Graded',  NULL),
('950100010', 4, '2024-02-12 10:45:00', 17.50, 'Graded',  NULL),

-- ═══════════════════════════════════════════════════════════
-- ASSIGNMENT 5: Phase 1 – ER Diagram (max: 50 pts, group)
-- ═══════════════════════════════════════════════════════════
('950100001', 5, '2024-02-09 22:00:00', 46.00, 'Graded',  NULL),
('950100002', 5, '2024-02-09 22:00:00', 46.00, 'Graded',  NULL),
('950100003', 5, '2024-02-09 23:30:00', 48.00, 'Graded',  NULL),
('950100004', 5, '2024-02-09 23:30:00', 48.00, 'Graded',  NULL),
('950100005', 5, '2024-02-10 09:00:00', 40.00, 'Graded',  5.00),   -- group submitted late
('950100006', 5, '2024-02-10 09:00:00', 40.00, 'Graded',  5.00),
('950100007', 5, '2024-02-09 21:00:00', 50.00, 'Graded',  NULL),
('950100008', 5, '2024-02-09 21:00:00', 50.00, 'Graded',  NULL),
('950100009', 5, '2024-02-09 20:00:00', 44.00, 'Graded',  NULL),
('950100010', 5, '2024-02-09 20:00:00', 44.00, 'Graded',  NULL),

-- ═══════════════════════════════════════════════════════════
-- ASSIGNMENT 6: Lab 2 – Phase 2 SQL DDL (max: 40 pts)
-- ═══════════════════════════════════════════════════════════
('950100001', 6, '2024-02-25 21:00:00', 38.00, 'Graded',  NULL),
('950100002', 6, '2024-02-25 22:30:00', 34.00, 'Graded',  NULL),
('950100003', 6, '2024-02-25 20:00:00', 40.00, 'Graded',  NULL),
('950100004', 6, '2024-02-25 23:45:00', 31.00, 'Graded',  NULL),
('950100005', 6, '2024-02-26 08:00:00', 28.00, 'Graded',  4.00),   -- late
('950100006', 6, '2024-02-25 19:30:00', 36.00, 'Graded',  NULL),
('950100007', 6, '2024-02-25 21:30:00', 39.00, 'Graded',  NULL),
('950100008', 6, '2024-02-27 11:00:00',  NULL, 'Missing', NULL),   -- missing
('950100009', 6, '2024-02-25 18:00:00', 37.50, 'Graded',  NULL),
('950100010', 6, '2024-02-25 17:00:00', 40.00, 'Graded',  NULL),

-- ═══════════════════════════════════════════════════════════
-- ASSIGNMENT 7: Midterm Exam (max: 100 pts, in-class)
-- ═══════════════════════════════════════════════════════════
('950100001', 7, '2024-03-04 12:15:00', 88.00, 'Graded',  NULL),
('950100002', 7, '2024-03-04 12:15:00', 74.00, 'Graded',  NULL),
('950100003', 7, '2024-03-04 12:15:00', 95.00, 'Graded',  NULL),
('950100004', 7, '2024-03-04 12:15:00', 81.00, 'Graded',  NULL),
('950100005', 7, '2024-03-25 10:00:00', 90.00, 'Graded',  NULL),   -- makeup (was excused)
('950100006', 7, '2024-03-04 12:15:00', 78.00, 'Graded',  NULL),
('950100007', 7, '2024-03-04 12:15:00', 92.00, 'Graded',  NULL),
('950100008', 7, '2024-03-04 12:15:00', 61.00, 'Graded',  NULL),
('950100009', 7, '2024-03-04 12:15:00', 85.00, 'Graded',  NULL),
('950100010', 7, '2024-03-04 12:15:00', 89.00, 'Graded',  NULL),

-- ═══════════════════════════════════════════════════════════
-- ASSIGNMENT 8: Phase 2 – Logical Design Document (max: 75 pts)
-- Mix of Graded, Pending, and Late to show lifecycle variety
-- ═══════════════════════════════════════════════════════════
('950100001', 8, '2024-03-10 21:00:00', 71.00, 'Graded',  NULL),
('950100002', 8, '2024-03-10 22:45:00', 65.00, 'Graded',  NULL),
('950100003', 8, '2024-03-10 20:00:00', 75.00, 'Graded',  NULL),
('950100004', 8, '2024-03-10 23:50:00',  NULL, 'Pending', NULL),   -- submitted, awaiting grade
('950100005', 8, '2024-03-11 07:30:00',  NULL, 'Pending', NULL),   -- submitted late, awaiting grade
('950100006', 8, '2024-03-10 19:00:00', 68.00, 'Graded',  NULL),
('950100007', 8, '2024-03-10 18:00:00', 74.00, 'Graded',  NULL),
('950100008', 8, '2024-03-10 23:00:00',  NULL, 'Pending', NULL),   -- submitted, awaiting grade
('950100009', 8, '2024-03-10 17:30:00', 70.00, 'Graded',  NULL),
('950100010', 8, '2024-03-10 16:00:00', 75.00, 'Graded',  NULL);


-- ============================================================
-- VERIFICATION QUERIES
-- ============================================================
-- Run after INSERT to confirm data loaded correctly.

-- Row counts per table
SELECT 'Student'       AS tbl, COUNT(*) AS row_count FROM Student
UNION ALL
SELECT 'ClassSession',          COUNT(*) FROM ClassSession
UNION ALL
SELECT 'LectureSession',        COUNT(*) FROM LectureSession
UNION ALL
SELECT 'LabSession',            COUNT(*) FROM LabSession
UNION ALL
SELECT 'ExamSession',           COUNT(*) FROM ExamSession
UNION ALL
SELECT 'Assignment',            COUNT(*) FROM Assignment
UNION ALL
SELECT 'Attendance',            COUNT(*) FROM Attendance
UNION ALL
SELECT 'Submission',            COUNT(*) FROM Submission;

-- Attendance summary by student
SELECT
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name)  AS student_name,
    SUM(a.status = 'Present')               AS present,
    SUM(a.status = 'Absent')                AS absent,
    SUM(a.status = 'Late')                  AS late,
    SUM(a.status = 'Excused')               AS excused
FROM Student s
JOIN Attendance a ON s.student_id = a.student_id
GROUP BY s.student_id, student_name
ORDER BY s.student_id;

-- Grade summary per student (graded assignments only)
SELECT
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name)  AS student_name,
    ROUND(SUM(sub.points_earned), 2)         AS total_points_earned,
    ROUND(SUM(a.max_points), 2)              AS total_points_possible,
    ROUND(SUM(sub.points_earned)
          / SUM(a.max_points) * 100, 1)     AS grade_pct
FROM Student s
JOIN Submission sub ON s.student_id = sub.student_id
JOIN Assignment a   ON sub.assignment_id = a.assignment_id
WHERE sub.status = 'Graded'
GROUP BY s.student_id, student_name
ORDER BY grade_pct DESC;

-- Late submissions with penalties
SELECT
    CONCAT(s.first_name, ' ', s.last_name)  AS student_name,
    a.title                                  AS assignment,
    sub.submitted_at,
    a.due_date,
    sub.late_penalty
FROM Submission sub
JOIN Student    s ON sub.student_id    = s.student_id
JOIN Assignment a ON sub.assignment_id = a.assignment_id
WHERE sub.status = 'Late'
   OR sub.late_penalty IS NOT NULL
ORDER BY sub.late_penalty DESC;

-- Full lecture session view (supertype JOIN subtype)
SELECT
    cs.session_id,
    cs.session_date,
    cs.topic,
    ls.lecture_format,
    ls.lecture_module,
    ls.slides_url,
    ls.recording_url
FROM ClassSession   cs
JOIN LectureSession ls ON cs.session_id = ls.session_id
ORDER BY cs.session_date;

-- ============================================================
-- END OF INSERTS
-- ============================================================
