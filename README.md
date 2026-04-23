# 🎓 Student Professionalism Tracker (SPT)
### Full-Stack Database Design Project | MySQL · Python · Jupyter

> A production-grade relational database system built from scratch — from conceptual ER modeling through physical schema implementation — designed to track student attendance, assignment submissions, and professionalism metrics for a university course.

---

## 📌 Project Overview

The **Student Professionalism Tracker (SPT)** is a semester-long capstone project for **Database Design** at **North Carolina Agricultural and Technical State University**. The project demonstrates the complete database development lifecycle across three phases:

| Phase | Focus | Deliverables |
|-------|-------|--------------|
| **Phase 1** | Conceptual Design | ER Diagram with IsA (Supertype/Subtype) relationships |
| **Phase 2** | Logical Design | Full relational schema — tables, keys, constraints, data types |
| **Phase 3** | Physical Implementation | MySQL DDL, sample data, analytics dashboard |

---

## 🗄️ Database Schema

The SPT schema consists of **8 tables** derived from a normalized ER diagram:

```
Student ──────────────────────────────────────────────────────────┐
    │                                                              │
    │ 1:M                                                          │ 1:M
    ▼                                                              ▼
Attendance ◄──── ClassSession (Supertype)              Submission ◄──── Assignment
                      │
                      │ IsA
              ┌───────┼────────┐
              ▼       ▼        ▼
        Lecture   Lab      Exam
        Session   Session  Session
```

### Entity Breakdown

| Table | Type | Primary Key | Description |
|-------|------|-------------|-------------|
| `Student` | Strong Entity | `student_id` (CHAR 9) | Enrolled students with 950xxxxxx ID format |
| `ClassSession` | Supertype | `session_id` (AI) | All class meetings — shared attributes |
| `LectureSession` | Subtype | `session_id` (shared PK/FK) | Format, module, slides & recording URLs |
| `LabSession` | Subtype | `session_id` (shared PK/FK) | Lab phase, software requirements |
| `ExamSession` | Subtype | `session_id` (shared PK/FK) | Exam type, duration, allowed materials |
| `Assignment` | Strong Entity | `assignment_id` (AI) | Work with deadlines and point values |
| `Attendance` | Associative | `attendance_id` (AI) | Resolves M:N between Student ↔ Session |
| `Submission` | Associative | `submission_id` (AI) | Resolves M:N between Student ↔ Assignment |

---

## ⚙️ Key Design Decisions

### IsA (Supertype/Subtype) Strategy
Rather than a single bloated `ClassSession` table full of NULLs, the schema uses the **separate tables strategy**:
- Shared attributes live in the `ClassSession` supertype
- Type-specific attributes are isolated in `LectureSession`, `LabSession`, and `ExamSession` subtypes
- Each subtype's `session_id` serves as **both PK and FK** (shared key pattern)
- Full session data is retrieved via a clean JOIN on `session_id`

### Business Rules Enforced at the Database Level

| Business Rule | Constraint Type | Implementation |
|---------------|-----------------|----------------|
| One attendance record per student per session | UNIQUE composite | `UNIQUE (student_id, session_id)` |
| One submission per student per assignment | UNIQUE composite | `UNIQUE (student_id, assignment_id)` |
| Valid attendance status only | ENUM | `ENUM('Present','Absent','Late','Excused')` |
| Assignment points must be positive | CHECK | `CHECK (max_points > 0)` |
| Student ID format: `950xxxxxx` | CHECK + REGEXP | `CHECK (student_id REGEXP '^950[0-9]{6}$')` |
| Session belongs to exactly one subtype | ENUM + separate tables | Discriminator + partition constraint |

### Referential Integrity
All foreign keys use `ON DELETE CASCADE / ON UPDATE CASCADE` — ensuring child records (attendance, submissions, subtype rows) are automatically managed when parent records change.

---

## 📁 Repository Structure

```
spt-database/
├── spt_logical_design.sql        # Full DDL — CREATE TABLE statements with all constraints
├── spt_inserts.sql               # Realistic sample data (10 students, 12 sessions, assignments)
├── spt_professionalism_dashboard.ipynb  # Analytics dashboard (Python + Jupyter)
├── SPT_Phase2_Logical_Design.pdf        # Full logical design document with rationale
└── SPT_ER_Diagram_Template_guide.pdf    # Phase 1 ER diagram & concept application guide
```

---

## 🚀 Getting Started

### Prerequisites
- MySQL Community Server 8.0+
- MySQL Workbench (optional, recommended)
- Python 3.x + Jupyter Notebook (for dashboard)

### Setup

```bash
# 1. Clone the repository
git clone https://github.com/YOUR_USERNAME/student-professionalism-tracker.git
cd student-professionalism-tracker

# 2. Create the schema
mysql -u root -p < spt_logical_design.sql

# 3. Load sample data
mysql -u root -p < spt_inserts.sql

# 4. Launch the analytics dashboard
jupyter notebook spt_professionalism_dashboard.ipynb
```

---

## 📊 Analytics Dashboard

The Jupyter notebook dashboard connects directly to the MySQL database and provides:

- **Attendance rate** per student and per session type
- **Submission timeliness** analysis (on-time vs. late vs. missing)
- **Professionalism score** calculation based on attendance and submission patterns
- Visual breakdowns by major, enrollment cohort, and assignment type

---

## 🧠 Concepts Demonstrated

This project showcases proficiency in:

- **ER Diagram Design** — entities, relationships, cardinality, weak/associative entities
- **IsA Supertype/Subtype Modeling** — shared key pattern, partition constraints
- **Relational Mapping** — systematic conversion from ER to relational schema
- **SQL DDL** — CREATE TABLE, PRIMARY KEY, FOREIGN KEY, UNIQUE, CHECK, ENUM, AUTO_INCREMENT
- **Data Integrity** — composite unique constraints, cascading actions, REGEXP validation
- **Normalization** — 1NF, 2NF, 3NF principles applied throughout
- **Data Type Selection** — CHAR vs. VARCHAR, DATE vs. DATETIME, DECIMAL vs. FLOAT
- **Python + SQL Integration** — Jupyter notebook connected to a live MySQL database

---

## 🏫 Course Information

**Course:** COMP 267 — Database Design  
**Institution:** North Carolina Agricultural and Technical State University  
**Semester:** Spring 2024  

---

## 📄 License

This project is for educational purposes. Feel free to use it as a reference or learning resource.

---

*Built with 💛💙 by Aggies — North Carolina A&T State University*
