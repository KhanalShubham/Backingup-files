# ST4004CMD: Week 1 Educational & Technical Audit Report

**Module:** ST4004CMD – Working with Data  
**Target Audience:** Second-Semester Undergraduate Artificial Intelligence Students  
**Audit Scope:** `Week-01` (Lessons 1 to 5)  
**Teaching Progression:** `DDL → DML → DQL → Filtering → Relational Modeling (Weeks 2–4)`  
**Audit Date:** November 2026  

---

## 1. Executive Summary

Week 1 has commenced teaching and forms the foundational cornerstone of the ST4004CMD SQL curriculum. The current lessons establish core concepts effectively, use intuitive analogies (e.g. car engine vs. dashboard for client-server; restaurant order for declarative programming; blank exam sheet for NULL), and maintain a consistent, accessible visual design.

This audit focuses exclusively on evaluating:
1. Pedagogical alignment with second-semester AI undergraduate capabilities.
2. Strict preservation of existing HTML layouts, CSS, Base64 imagery, and styling.
3. The practical workflow in **Lesson 4** (`CREATE DATABASE → USE → CREATE TABLE → Basic Constraints → INSERT INTO → SELECT * → SELECT specific columns`).
4. Identifying minimal, non-disruptive refinements for instructor review before implementation.

---

## 2. Lesson-by-Lesson Detailed Audit

### Lesson 1: MySQL & Workbench Installation
**File:** `Week-01/lesson_01_mysql_workbench_installation_shareable.html`  
**Size:** 17,100 bytes | **Figures:** 1 (`Figure 1.1: Typing SQL statements in Workbench Query Editor`)

- **Existing Topics & Sequence:**
  1. *Server vs. Workbench:* Client-server architecture, car engine vs. dashboard analogy.
  2. *Installation Checklist:* Step-by-step guidance, Community Server 8.0+, port 3306, root password security.
  3. *Connecting to the Server:* Connecting to local instance `127.0.0.1:3306`, Workbench user interface overview.
  4. *Three Common Installation Problems:* Service startup issues (`services.msc`), password typos, port collisions.
  5. *Your First Test Query:* Executing `SELECT VERSION(), NOW(), 'MySQL is Ready!' AS status;`.
- **What is Working Well (Preserve):**
  - The dashboard vs. engine analogy demystifies the client-server distinction immediately.
  - The troubleshooting checklist proactively resolves the top 3 first-day lab setup roadblocks.
  - The test query gives students instant visual validation in the Result Grid without needing prior schema creation.
- **Missing / Confusing Explanations:**
  - None that hinder teaching. A single explanatory sentence connecting MySQL local instance connectivity to downstream Python/Jupyter database connectors (e.g. `mysql-connector-python`) would provide valuable contextual grounding for AI students.
- **SQL Examples & Runtime Check:**
  - `SELECT VERSION(), NOW(), 'MySQL is Ready!' AS status;` — Valid, deterministic, and safe across MySQL 8.0/8.4.
- **Student Difficulty Rating:** Appropriate for Week 1 (Beginner).

---

### Lesson 2: What is SQL & A Brief History
**File:** `Week-01/lesson_2_sql_history_shareable.html`  
**Size:** 1,428,849 bytes | **Figures:** 4 (`Figure 2.1` to `Figure 2.4`)

- **Existing Topics & Sequence:**
  1. *What is SQL? Declarative vs. Imperative:* Contrast with Python/Java/C++, restaurant ordering analogy.
  2. *Before SQL: Early Data Processing:* Paper ledgers, tape drives, IBM System/360 (`Figure 2.1`).
  3. *The Pioneers of SQL:* Dr. Edgar F. Codd (`Figure 2.2`), Donald Chamberlin & Raymond Boyce (`Figure 2.3`).
  4. *Key Historical Milestones (1970–1995):* 1970 Codd paper, 1974 SEQUEL, 1979 Oracle, 1986/1987 ANSI/ISO standards, SQL-92, 1995 MySQL launch (`Figure 2.4`).
  5. *Why SEQUEL was Renamed to SQL:* Hawker Siddeley trademark dispute, pronunciation convention ("ess-cue-el" and "sequel").
- **What is Working Well (Preserve):**
  - The declarative vs. imperative pizza-ordering analogy is memorable and academically sound.
  - High historical engagement without unnecessary technical trivia.
  - Base64 historic imagery is self-contained and visually appealing.
- **Missing / Confusing Explanations:**
  - AI undergraduates write imperative code daily (Python `for` loops, NumPy arrays). A brief note highlighting that SQL operates on *sets of records* rather than iterative item-by-item loops will solidify their conceptual shift.
- **SQL Examples & Runtime Check:**
  - Conceptual lesson; no SQL queries required.
- **Student Difficulty Rating:** Highly approachable (Beginner).

---

### Lesson 3: Database Terminology & Core Data Types
**File:** `Week-01/lesson_03_database_terminology_shareable.html`  
**Size:** 922,637 bytes | **Figures:** 4 (`Figure 3.1` to `Figure 3.4`)

- **Existing Topics & Sequence:**
  1. *Data vs. Information:* Raw facts vs. contextual meaning (`Figure 3.1`).
  2. *Anatomical Structure of a Table:* Relations, columns/attributes, rows/tuples, Primary Keys (`Figure 3.2`).
  3. *The Five Categories of SQL Commands:* DDL, DML, DQL, DCL, TCL (`Figure 3.3`).
  4. *Core MySQL Data Types:* Numeric (`INT`, `DECIMAL(M,D)`, `FLOAT`), String (`VARCHAR`, `CHAR`, `TEXT`), Temporal (`DATE`, `DATETIME`).
  5. *NULL vs. Zero vs. Empty String:* Blank exam sheet analogy (`Figure 3.4`).
- **What is Working Well (Preserve):**
  - Section 3 introduces the five language categories (DDL, DML, DQL, DCL, TCL), establishing the roadmap for the entire module.
  - Section 5 and `Figure 3.4` (Zero vs. Empty String vs. NULL) are critical prerequisites for understanding the NULL trap in Lesson 5.
- **Missing / Confusing Explanations:**
  - In Section 4 (Data Types), constraints (`PRIMARY KEY`, `AUTO_INCREMENT`, `NOT NULL`) are introduced in the diagram and text, but would benefit from a compact summary box directly connecting column data types to table constraints in preparation for Lesson 4.
- **SQL Examples & Runtime Check:**
  - Explanatory definitions and syntax snippets are accurate.
- **Student Difficulty Rating:** Well-calibrated (Beginner to Intermediate).

---

### Lesson 4: First Queries & Basic SELECT
**File:** `Week-01/lesson_04_first_queries_basic_select_shareable.html`  
**Size:** 206,501 bytes | **Figures:** 3 (`Figure 4.1` to `Figure 4.3`)

- **Existing Topics & Sequence:**
  1. *The Four-Step Workflow:* `CREATE DATABASE → CREATE TABLE → INSERT VALUES → SELECT` (`Figure 4.1`).
  2. *Creating and Activating Your Database:* `CREATE DATABASE college_db; USE college_db;` (`Figure 4.2`).
  3. *Creating the Table & Inserting Sample Data:* Combined `CREATE TABLE students (...)` and `INSERT INTO students (...) VALUES (...)`.
  4. *Viewing Stored Records (SELECT \*):* `SELECT * FROM students;` (`Figure 4.3`).
  5. *Selecting Specific Columns & Using Aliases:* Projection with `AS`.
  6. *Removing Duplicates with SELECT DISTINCT:* Distinct department values.

- **Detailed Evaluation Against Preferred Workflow:**
  The preferred sequence for AI undergraduates is:
  ```
  1. CREATE DATABASE
  2. USE database
  3. CREATE TABLE
  4. Basic constraints (PRIMARY KEY, AUTO_INCREMENT, NOT NULL, NULL)
  5. INSERT INTO (populating records)
  6. SELECT * (verifying initial data)
  7. SELECT specific columns (projection and aliases)
  ```
  **Findings:**
  - All 7 concepts exist in the current file, but **Section 3 lumps `CREATE TABLE` and `INSERT INTO` together** in a single code block and heading.
  - Consequently, students encounter table definitions, column constraints, and multiple-row inserts simultaneously, obscuring the boundary between **DDL (structural definition)** and **DML (data manipulation)**.
  - The constraints (`PRIMARY KEY`, `AUTO_INCREMENT`, `NOT NULL`, `NULL`) are present in the SQL snippet, but lack explicit bulleted definitions explaining *why* each constraint is placed on each column.

- **Proposed Minimal Improvement (No Design Change):**
  - Keep all existing text, styling, and images.
  - Simply split Section 3 into two distinct, sequential sections:
    - **Section 3: Creating the Table with Constraints (DDL):** Isolate `CREATE TABLE students (...)` and explicitly explain `PRIMARY KEY`, `AUTO_INCREMENT`, `NOT NULL`, and `NULL`.
    - **Section 4: Inserting Data Rows (DML):** Isolate `INSERT INTO students (...) VALUES (...)`, explaining row-by-row syntax.
    - Subsequent sections renumber naturally to:
      - *Section 5:* Viewing Stored Records (`SELECT *`) with `Figure 4.3`.
      - *Section 6:* Selecting Specific Columns & Using Aliases (`AS`).
      - *Section 7:* Removing Duplicates with `SELECT DISTINCT`.
  - This establishes the strict, clean pedagogical flow: **DDL → DML → DQL**.

- **SQL Examples & Runtime Check:**
  - All SQL examples are completely valid and execute without warnings on MySQL 8.0/8.4.
- **Student Difficulty Rating:** Beginner-friendly; splitting Section 3 significantly improves pacing.

---

### Lesson 5: Filtering with WHERE & The NULL Trap
**File:** `Week-01/lesson_05_where_null_trap_shareable.html`  
**Size:** 25,456 bytes | **Figures:** 1 (`Figure 5.1: Workbench Result Grid`)

- **Existing Topics & Sequence:**
  1. *Filtering Rows with WHERE:* Syntax structure (`SELECT ... FROM ... WHERE ...`).
  2. *Comparison Operators:* Table of `=`, `!=` / `<>`, `>`, `>=`, `<`, `<=`.
  3. *Quotes for Text vs. Numbers:* Single quotes for string literals vs. unquoted numbers.
  4. *The Dangerous NULL Equality Trap:* Why `= NULL` evaluates to `UNKNOWN` (0 rows returned) and how to properly use `IS NULL` / `IS NOT NULL`.
  5. *Summary of 4 Common Student Errors:* Quoting numeric fields, unquoted text literals, `= NULL`, and omitting semicolons.
- **What is Working Well (Preserve):**
  - Section 4 addresses the single most frequent student mistake in SQL testing (`WHERE gpa = NULL`).
  - Section 5 directly targets habitual lab syntax errors.
  - `Figure 5.1` provides immediate visual confirmation of the Result Grid output.
- **Missing / Confusing Explanations:**
  - The lesson is tightly organized and highly effective as-is.
- **SQL Examples & Runtime Check:**
  - Queries correctly execute against `college_db.students`.
- **Student Difficulty Rating:** Beginner to Early Intermediate.

---

## 3. Cross-Lesson Shared Design & Technical Check

1. **CSS Consistency:**
   - All 5 HTML files utilize the identical root CSS variable palette:
     `--blue: #285fc5`, `--navy: #172b4d`, `--ink: #253247`, `--muted: #607087`, `--line: #dce4ef`, `--paper: #fff`, `--wash: #f4f7fb`.
   - Sheet container width (`min(940px, calc(100% - 32px))`) and Inter typography remain strictly consistent.
2. **Navigation & Topline Check:**
   - Topline banners (`ST4004CMD: WORKING WITH DATA...`) and footer navigation buttons (`← Previous / Next →`) were verified as completely removed.
3. **Asset Portability:**
   - All 13 image figures across Week 1 are self-contained Base64 data strings. No broken external HTTP links or missing relative assets exist.

---

## 4. Potential Technical Risks & Mitigation

| Potential Risk | Impact | Recommended Mitigation |
| :--- | :--- | :--- |
| **Simultaneous DDL and DML in Lesson 4** | Cognitive overload for students new to database concepts. | Split Section 3 into dedicated DDL (`CREATE TABLE`) and DML (`INSERT INTO`) sections. |
| **Three-Valued Logic in Python vs. SQL** | AI students may expect `None == None` behavior from Python. | Emphasize in Lesson 5 that SQL `NULL` signifies *unobserved/unknown*, requiring `IS NULL`. |
| **Overwriting HTML Layouts** | Visual regression or loss of embedded images. | Maintain strict editing policy: modify only markdown audit references until approval is granted. |

---

## 5. Next Steps for Implementation

- **Action:** Awaiting instructor confirmation on the proposed Section 3 split in Lesson 4.
- **Zero Impact on Weeks 2–4:** No changes to Weeks 2, 3, or 4 are required or proposed.
