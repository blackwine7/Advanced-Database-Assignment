# School Management Database (ADBS)

A relational database schema built with **PostgreSQL** and designed using **pgAdmin 4** to manage school administration, teachers, classes, courses, and student enrollments.

## Authors
* **MEKOUENG SOUP KILIAN VEREL**
* **MOFOR NKENGLEFACK DIAMOND**

**Date:** December 2026

---

## Entity-Relationship Diagram (ERD)
*(Replace `erd-screenshot.png` below with the exact filename of your image inside the `adbs` folder)*

![School Management Database ERD](./erd-screenshot.png)

---

## Database Schema Overview

The database consists of **9 tables** divided into core entity tables and junction tables to handle many-to-many relationships:

### 1. Core Entity Tables
* **`administration`**: Stores system administrators' credentials and contact details (`id`, `name`, `email`, `password`, `tel`).
* **`management`**: Stores school management records linked to administration (`code`, `name`, `tel`, `email`, `address`).
* **`teacher`**: Stores teacher profiles, specializations, and the administrator who manages them (`id`, `name`, `admin_id`, `course_title`, `specialisation`, `email`, `tel`).
* **`class`**: Stores class details, academic levels, and academic years (`id`, `name`, `level`, `academic_year`, `course_title`).
* **`course`**: Stores available courses and their credit hours (`id`, `title`, `credit_hours`, `description`).
* **`student`**: Stores student records, contact information, enrollment dates, and assigned class (`id`, `stud_name`, `dob`, `tel`, `email`, `class_id`, `gender`, `enroll_date`).

### 2. Junction Tables (Many-to-Many Relationships)
* **`teacher_course`**: Links teachers to the courses they teach (`teacher_id`, `course_id`).
* **`class_course`**: Links classes to their assigned courses (`class_id`, `course_id`).
* **`student_course`**: Tracks student course enrollments (`student_id`, `course_id`).

---

## How to Run the SQL Script

1. Open **pgAdmin 4** (or `psql` in your terminal) and connect to your PostgreSQL server.
2. Create a new database (e.g., `school_management`).
3. Open the **Query Tool**, load the `.sql` file from this repository, and execute it to generate all tables and foreign key constraints.
