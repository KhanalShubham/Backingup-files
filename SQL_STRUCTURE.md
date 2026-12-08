# ST4004CMD: Working with Data — Complete SQL Curriculum Architecture & Master Reference

A comprehensive curriculum architecture and technical reference guide for the database component of **ST4004CMD: Working with Data**, tailored for **second-semester undergraduate students in Artificial Intelligence**.

---

## 1. Curriculum Overview & Educational Philosophy

### Target Audience

- **Cohort:** Second-semester BSc (Hons) Artificial Intelligence undergraduates.
- **Prerequisites:** Basic programming familiarity (variables, conditions, loops) and foundational IT literacy.
- **Pedagogical Progression:** Progressive transition from declarative query fundamentals to relational joins, data aggregation, transactions, and introductory stored programmability.

### Core Teaching Principles & Preferred Progression

1. **Structured Progression (DDL → DML → DQL):** Enforce a clear, sequential learning progression:
   - **DDL (Data Definition Language):** Establish schema containers (`CREATE DATABASE`, `USE`, `CREATE TABLE` with primary keys, auto-increment, and nullability constraints).
   - **DML (Data Manipulation Language):** Populate and maintain records (`INSERT INTO`, and safe `UPDATE`/`DELETE` with `WHERE`).
   - **DQL (Data Query Language):** Extract, project, and inspect data (`SELECT *`, selective projection with `AS`, and deduplication with `DISTINCT`).
   - **Filtering & Logic:** Single and multi-condition filtering (`WHERE`, `IS NULL`, `AND`/`OR`/`NOT`, `BETWEEN`, `IN`, `LIKE`).
   - **Relational Joins & Transactions:** Progressing to multi-table integrity, `JOIN`s, subqueries, and ACID transaction boundaries in Weeks 2–4.
2. **Declarative vs. Imperative Mindset:** Shift student thinking from step-by-step programmatic loops (e.g., Python `for` loops) to set-based declarative queries (_what_ data is required, leaving optimization to MySQL's query engine).
3. **AI & Data Science Relevance:** Connect every database concept to downstream AI workflows:
   - `SELECT`, `WHERE`, `ORDER BY`: Feature projection and row filtering for dataset curation.
   - `IS NULL` / `IS NOT NULL`: Missing value detection and data cleaning.
   - `GROUP BY`, `AVG()`, `COUNT()`: Summary statistics, feature engineering, and distribution analysis.
   - `INNER JOIN`, `LEFT JOIN`: Merging feature tables, handling unobserved interactions, and relational integrity.
4. **Workbench-Centric Practicality:** Every statement and schema is designed for direct execution within MySQL Workbench 8.0/8.4, with instant visual feedback via the Result Grid.
5. **Safety & Best Practices:** Enforce safe DML habits (`UPDATE`/`DELETE` strictly bounded with `WHERE`) and sensible data typing (`DECIMAL` over `FLOAT` for financial/precision data).

---

## 2. Directory & File Organization

The repository contains 20 standalone HTML lesson guides distributed across four weekly directories, styled with a unified academic visual design system:

```text
sql/
├── SQL_STRUCTURE.md                                                  # Master architecture, schema definitions & query reference
├── Week-01/
│   ├── lesson_01_mysql_workbench_installation_shareable.html         # Client-Server architecture, Workbench setup, First query
│   ├── lesson_2_sql_history_shareable.html                           # SQL origins, Declarative vs Imperative, RDBMS vs NoSQL
│   ├── lesson_03_database_terminology_shareable.html                 # Tables, Rows, Columns, Primary Keys, Data Types
│   ├── lesson_04_first_queries_basic_select_shareable.html           # 4-Step workflow, Database creation, SELECT, Projection
│   └── lesson_05_where_null_trap_shareable.html                      # WHERE filtering, Comparison operators, Three-valued logic (NULL)
├── Week-02/
│   ├── lesson_01_logical_operators_and_or_not_shareable.html         # AND, OR, NOT, Operator precedence & parentheses
│   ├── lesson_02_range_list_pattern_matching_shareable.html          # BETWEEN, IN lists, LIKE pattern matching (%, _)
│   ├── lesson_03_sorting_limiting_results_shareable.html             # ORDER BY (ASC/DESC), LIMIT, OFFSET pagination formula
│   ├── lesson_04_aggregate_summary_functions_shareable.html          # COUNT(*), COUNT(col), SUM, AVG, MIN, MAX, Aliases (AS)
│   └── lesson_05_grouping_data_group_filtering_shareable.html        # GROUP BY, HAVING vs WHERE, 9-step execution lifecycle
├── Week-03/
│   ├── lesson_01_table_relationships_foreign_keys_shareable.html     # Foreign Keys, Parent vs Child tables, Relational modeling
│   ├── lesson_02_referential_integrity_on_delete_actions_shareable.html # RESTRICT, CASCADE, SET NULL, NO ACTION
│   ├── lesson_03_set_theory_foundations_sql_joins.html               # Mathematical sets, Union/Intersection/Difference, Venn diagrams
│   ├── lesson_04_sql_joins_inner_outer_shareable.html                # INNER JOIN, LEFT JOIN, RIGHT JOIN, Anti-joins & 4-table JOINs
│   └── lesson_05_introductory_subqueries_shareable.html              # Scalar subqueries, Multi-row subqueries (IN)
└── Week-04/
    ├── lesson_01_transaction_management_acid_properties_shareable.html # Transactions, ACID guarantees, COMMIT, ROLLBACK, Autocommit
    ├── lesson_02_savepoints_partial_rollbacks_shareable.html         # SAVEPOINT, Partial rollbacks, RELEASE SAVEPOINT
    ├── lesson_03_stored_procedures_parameters_shareable.html         # DELIMITER, Stored Procedures, IN, OUT, INOUT parameters
    ├── lesson_04_user_defined_functions_udf_shareable.html           # Deterministic Scalar Functions, Procedures vs Functions
    └── lesson_05_temporary_tables_integrated_capstone_shareable.html # TEMPORARY TABLE lifecycle, Capstone project implementation
```

---

## 3. Four-Week Pedagogical Roadmap

| Week       | Week Title                                   | Core Lessons                                                                                                                                                        | Practical Competencies                                                                                                                         | AI / Data Relevance                                                                                      |
| :--------- | :------------------------------------------- | :------------------------------------------------------------------------------------------------------------------------------------------------------------------ | :--------------------------------------------------------------------------------------------------------------------------------------------- | :------------------------------------------------------------------------------------------------------- |
| **Week 1** | **Introduction to MySQL**                    | 1. Workbench & Environment<br>2. SQL Origins & Declarative Logic<br>3. Terminology & Data Types<br>4. First Queries & SELECT<br>5. WHERE & The NULL Trap            | Connect to MySQL server, create database/tables, insert test records, execute projection, and master three-valued logic (`IS NULL`).           | Establishing clean dataset ingestion pipelines and identifying missing data points.                      |
| **Week 2** | **Filtering, Sorting & Aggregating Data**    | 1. AND, OR, NOT Logic<br>2. BETWEEN, IN, LIKE<br>3. ORDER BY & LIMIT Pagination<br>4. Aggregate Functions<br>5. GROUP BY & HAVING                                   | Combine boolean logic, filter text with wildcards, paginate large result sets, compute summary statistics, and master execution order.         | Feature selection, numerical binning, text search, and distribution metrics for ML exploratory analysis. |
| **Week 3** | **Table Relationships, Joins & Subqueries**  | 1. Relationships & Foreign Keys<br>2. Referential Integrity & Actions<br>3. Multi-Table INNER JOIN<br>4. Outer Joins & Anti-Joins<br>5. Introductory Subqueries     | Model 1:N relations, enforce referential integrity (`CASCADE`, `RESTRICT`), combine tables through keys, and isolate unmatched rows.           | Merging multi-source datasets (e.g. user profiles + interaction logs) into unified feature matrices.     |
| **Week 4** | **Transactions, Procedures & Functions**     | 1. Transactions & ACID Guarantees<br>2. SAVEPOINTs & Partial Rollbacks<br>3. Stored Procedures<br>4. User-Defined Functions (UDF)<br>5. Temporary Tables & Capstone | Enforce atomic banking transfers, handle transactional errors, build reusable procedures, compute deterministic scalar values, and stage data. | Data pipeline automation, feature transformation routines, and temporary feature staging tables.         |

---

## 4. Practical Database Schemas

This section provides an in-depth breakdown of the educational topics, sample queries, student pitfalls, and competencies covered in each of the 20 lesson files.

### 4.1. Week 1: Introduction to MySQL

#### Lesson 1: MySQL & Workbench Installation

- **HTML File:** `Week-01/lesson_01_mysql_workbench_installation_shareable.html`
- **Core Topics:**
  1. Client-Server Architecture (MySQL Server background daemon vs. MySQL Workbench GUI client).
  2. Platform Installation Guides (Windows MSI installer, macOS DMG, Linux APT/RPM packages).
  3. Default port `3306`, root account credential configuration, and secure connection setup.
  4. Troubleshooting common installation hurdles (service not running, port conflicts, authentication failures).
  5. Sanity check verification query: `SELECT VERSION(), NOW();`.
- **Student Pitfalls Avoided:** Confusing the visual Workbench application with the underlying database server engine.

#### Lesson 2: What is SQL & Declarative Logic

- **HTML File:** `Week-01/lesson_2_sql_history_shareable.html`
- **Core Topics:**
  1. Relational revolution: Edgar F. Codd’s landmark 1970 paper and IBM System R.
  2. The history of SEQUEL and why it was renamed to SQL due to trademark conflicts.
  3. Declarative vs. Imperative programming: Instructing the DBMS _what_ records are needed versus writing imperative procedural loops (`for`/`while`) in Python or C++.
  4. RDBMS vs. NoSQL comparative landscape: When to choose structured ACID relational databases over document, key-value, or graph stores.
- **Key Takeaway:** Cultivating set-based declarative thinking before writing complex queries.

#### Lesson 3: Database Terminology & Core Data Types

- **HTML File:** `Week-01/lesson_03_database_terminology_shareable.html`
- **Core Topics:**
  1. Distinction between raw data and contextual information.
  2. Table anatomy: Relations (tables), Tuples (rows/records), Attributes (columns/fields).
  3. Primary Key definition and uniqueness guarantees.
  4. The 5 SQL sublanguages: DDL (`CREATE`, `ALTER`, `DROP`), DML (`INSERT`, `UPDATE`, `DELETE`), DQL (`SELECT`), DCL (`GRANT`, `REVOKE`), and TCL (`COMMIT`, `ROLLBACK`).
  5. MySQL data types reference: Integer types (`INT`), Fixed-point decimals (`DECIMAL(p, s)` for financial/precision data), Variable-length text (`VARCHAR`), Dates (`DATE`), and Categorical sets (`ENUM`).
  6. The critical distinction between `NULL` (unknown/missing), `0` (numeric zero), and `''` (empty string).
- **AI Relevance:** Proper numeric typing prevents floating-point inaccuracies during feature extraction.

#### Lesson 4: First Queries & Basic SELECT

- **HTML File:** `Week-01/lesson_04_first_queries_basic_select_shareable.html`
- **Core Topics:**
  1. The practical 4-step database setup workflow:
     - Step 1: `CREATE DATABASE IF NOT EXISTS college_db;`
     - Step 2: `USE college_db;`
     - Step 3: `CREATE TABLE students (...)` with `PRIMARY KEY`, `AUTO_INCREMENT`, and `NOT NULL`.
     - Step 4: `INSERT INTO students (...) VALUES (...)` (single and multi-row insertion).
  2. Full table retrieval using `SELECT * FROM students;`.
  3. Targeted column projection (`SELECT full_name, department, gpa FROM students;`).
  4. Providing human-readable aliases with `AS` (`SELECT full_name AS "Student Name"`).
  5. Eliminating redundant duplicate rows with `SELECT DISTINCT department FROM students;`.
- **Hands-On Exercises:** Creating the table, inserting custom student records, and projecting distinct age groups.

#### Lesson 5: Filtering with WHERE & The NULL Trap

- **HTML File:** `Week-01/lesson_05_where_null_trap_shareable.html`
- **Core Topics:**
  1. Row-level filtering syntax using the `WHERE` clause.
  2. Standard comparison operators (`=`, `!=` / `<>`, `<`, `>`, `<=`, `>=`).
  3. Quoting conventions: Single quotes for string and date literals vs. bare numbers for numerics.
  4. Three-Valued Logic: `TRUE`, `FALSE`, and `UNKNOWN`.
  5. The dangerous NULL equality trap: Why `= NULL` or `!= NULL` always yields `UNKNOWN` and returns zero rows.
  6. Correct NULL checking syntax: `IS NULL` and `IS NOT NULL`.
  7. Analysis of the top 4 common beginner mistakes.
- **AI Relevance:** Detecting missing feature values (`IS NULL`) is the first step in any data cleaning and imputation pipeline.

---

### 4.2. Week 2: Filtering, Sorting & Aggregating Data

#### Lesson 1: Logical Operators (AND, OR, NOT)

- **HTML File:** `Week-02/lesson_01_logical_operators_and_or_not_shareable.html`
- **Core Topics:**
  1. Combining multiple predicates with `AND` (both conditions must evaluate to `TRUE`).
  2. Inclusive matching with `OR` (at least one condition must evaluate to `TRUE`).
  3. Inverting truth evaluations with `NOT`.
  4. Operator precedence hierarchy: `NOT` evaluates first, followed by `AND`, followed by `OR`.
  5. The Precedence Trap: Why `WHERE dept = 'Computing' OR dept = 'Business' AND gpa > 3.50` produces unintended results without explicit parentheses `()`.
- **Workbench Diagram:** High-resolution MySQL Workbench mockup demonstrating `WHERE course = 'Computer Science' AND marks > 80;`.

#### Lesson 2: Range, List & Pattern Matching

- **HTML File:** `Week-02/lesson_02_range_list_pattern_matching_shareable.html`
- **Core Topics:**
  1. Continuous range queries with `BETWEEN ... AND` (inclusive of lower and upper boundaries).
  2. Discrete set membership queries with `IN (...)` as a clean alternative to chained `OR` conditions.
  3. Text pattern matching using `LIKE` and wildcards:
     - `%`: Matches zero or more arbitrary characters (e.g., `'A%'` for names starting with A).
     - `_`: Matches exactly one single character (e.g., `'_a%'` for names where the second letter is a).
- **AI Relevance:** Text filtering and wildcard queries form the foundation of lexical feature extraction.

#### Lesson 3: Sorting & Limiting Query Results

- **HTML File:** `Week-02/lesson_03_sorting_limiting_results_shareable.html`
- **Core Topics:**
  1. Sorting result sets with `ORDER BY`.
  2. Ascending (`ASC`, default) vs. Descending (`DESC`) sorting order.
  3. Multi-column hierarchical sorting (e.g., `ORDER BY department ASC, gpa DESC`).
  4. Restricting output volume with `LIMIT n` (essential for extracting top-N candidates).
  5. Database-level pagination using `LIMIT n OFFSET m`.
  6. The general web pagination formula: `OFFSET = (page_number - 1) * page_size`.
- **Practical Application:** Efficiently streaming and batching training samples from massive database tables.

#### Lesson 4: Aggregate & Summary Functions

- **HTML File:** `Week-02/lesson_04_aggregate_summary_functions_shareable.html`
- **Core Topics:**
  1. The five standard SQL aggregate functions: `COUNT`, `SUM`, `AVG`, `MIN`, `MAX`.
  2. The critical difference between `COUNT(*)` (counts all table rows including those with NULLs) and `COUNT(column)` (counts only non-NULL entries).
  3. Handling NULL values in mathematical aggregations (e.g., `AVG(gpa)` automatically ignores NULL rows).
  4. Assigning meaningful column aliases (`AS`) to aggregate output metrics.
- **AI Relevance:** Computing dataset summary statistics (mean, min, max, count) directly in the database engine.

#### Lesson 5: Grouping Data & Group Filtering

- **HTML File:** `Week-02/lesson_05_grouping_data_group_filtering_shareable.html`
- **Core Topics:**
  1. Partitioning rows into category buckets with `GROUP BY`.
  2. Summary statistics computed per group (e.g., average GPA per department).
  3. Filtering aggregated groups using `HAVING` vs. filtering individual rows with `WHERE`.
  4. Why aggregate functions (`COUNT`, `AVG`) cannot appear inside a `WHERE` clause.
  5. The complete 9-Step Logical SQL Execution Lifecycle:
     `FROM` → `JOIN/ON` → `WHERE` → `GROUP BY` → `HAVING` → `SELECT` → `DISTINCT` → `ORDER BY` → `LIMIT/OFFSET`.
  6. Understanding why aliases defined in `SELECT` cannot be referenced in `WHERE` but work in `ORDER BY`.

---

### 4.3. Week 3: Table Relationships, Joins & Subqueries

#### Lesson 1: Table Relationships & Foreign Keys

- **HTML File:** `Week-03/lesson_01_table_relationships_foreign_keys_shareable.html`
- **Core Topics:**
  1. Principles of relational normalization and eliminating data redundancy (decomposition into parent and child relations).
  2. Primary Key (unique row identifier) vs. Foreign Key (referential pointer to a parent table).
  3. Parent (referenced) tables vs. Child (referencing) tables.
  4. One-to-Many (1:N) relationship modeling using the `college_db` schema (`students` ──► `attendance`) and `nepal_tourism` schema.
  5. Defining foreign key constraints in DDL using `CONSTRAINT fk_name FOREIGN KEY (col) REFERENCES parent(col)`.
  6. The Gatekeeper Role: Observing and diagnosing **MySQL Error 1452** when attempting to insert orphaned child rows.
  7. Visualizing relational schemas using responsive inline SVG diagrams.
- **Hands-On Exercises:** Verifying foreign keys via `information_schema.KEY_COLUMN_USAGE` and schema relationship mapping.

#### Lesson 2: Referential Integrity & ON DELETE Actions

- **HTML File:** `Week-03/lesson_02_referential_integrity_on_delete_actions_shareable.html`
- **Core Topics:**
  1. Understanding referential integrity: Preventing dangling pointers and orphaned child records.
  2. The four standard `ON DELETE` / `ON UPDATE` actions:
     - `RESTRICT` / `NO ACTION`: Blocks parent row deletion if dependent child records exist (MySQL default behavior). Demonstrating **MySQL Error 1451**.
     - `CASCADE`: Automatically propagates parent deletions or primary key updates downstream to child records.
     - `SET NULL`: Disassociates child records by nullifying foreign keys when the parent is removed (requires nullable FK).
  3. The Power of `ON UPDATE CASCADE`: Keeping child keys automatically synchronized when parent primary keys are modified.
  4. Critical Safety Warning: The silent data destruction hazard of `CASCADE` in enterprise and AI production pipelines.
  5. Modifying foreign keys: Dropping and recreating constraints via `ALTER TABLE`.
- **Hands-On Exercises:** Constraint verification, intentional integrity tests, and architecture decision matrices.

#### Lesson 3: Set Theory Foundations for SQL JOINs

- **HTML File:** `Week-03/lesson_03_set_theory_foundations_sql_joins.html`
- **Core Topics:**
  1. Mathematical sets, elements, membership (`∈`, `∉`), empty set (`∅`), subsets (`⊆`), and universal set (`U`).
  2. Set operations with step-by-step calculations and inline SVG Venn diagrams: Union (`∪`), Intersection (`∩`), and Set Differences (`A − B`, `B − A`).
  3. Connecting set IDs (`Students = {1..5}`, `Attendance = {1, 2, 4}`) to database tables and conceptualizing `INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`, and `FULL OUTER JOIN`.
  4. Distinguishing SQL `JOIN` (horizontal column combination) from SQL `UNION` (vertical row stacking), and explaining why `JOIN` results can repeat keys (1:N).
- **Hands-On Exercises:** Classroom set-operation activity and 10-question Knowledge Check with separate answer keys.

#### Lesson 4: SQL JOINs (INNER, LEFT, RIGHT & Multi-Table Queries)

- **HTML File:** `Week-03/lesson_04_sql_joins_inner_outer_shareable.html`
- **Core Topics:**
  1. Complete `college_db` reference tables (`students`, `attendance`) displayed upfront for tracing keys.
  2. `INNER JOIN`: Two-table syntax with table aliases (`s`, `a`), `WHERE` filtering, `GROUP BY` aggregations, and expected output tables.
  3. `LEFT JOIN`: Preserving all primary records and populating unmatched child columns with `NULL` (`Aayush Thapa`, `Bipin Gurung`).
  4. The Anti-Join Pattern: Using `LEFT JOIN ... WHERE child.primary_key IS NULL` to isolate unmatched records.
  5. `RIGHT JOIN` symmetry and why enterprise SQL standardizes on `LEFT JOIN`.
  6. Multi-Table Joins on `nepal_tourism`: Complete 4-table reference tables (`provinces`, `tourist_spots`, `trekking_routes`, `hotels`), 3-table & 4-table `INNER JOIN` queries, and `nepal_tourism` Anti-Join with expected output tables.
  7. Common traps: Cartesian products (missing `ON` clause) and ambiguous column references (**MySQL Error 1052**).
- **AI Relevance:** Joining normalized relational tables into flat 2D feature tables for machine learning model ingestion.
- **Hands-On Exercises:** Province-wise hotel filtering, student attendance counts with `LEFT JOIN`, and `nepal_tourism` anti-joins.

#### Lesson 5: Introductory Subqueries

- **HTML File:** `Week-03/lesson_05_introductory_subqueries_shareable.html`
- **Core Topics:**
  1. Concept of nested queries: Inner queries evaluating first to supply values to the outer query.
  2. Scalar subqueries: Returning a single scalar value ($1 \times 1$) for comparison (e.g. students with GPA above the university average).
  3. Scalar subqueries inside `SELECT` projections: Calculating individual student deviation against university benchmarks.
  4. Multi-row subqueries using `IN` and `NOT IN`: Dynamically filtering rows based on an ID list generated by an inner query on `nepal_tourism` (e.g. destinations with luxury hotels).
  5. Subqueries vs. `JOIN`s: Performance tradeoffs, optimizer transformations (Semi-Joins), and readability comparisons.
  6. Common subquery traps: Multi-row equality errors (**MySQL Error 1242**) and the dangerous `NOT IN` NULL trap in three-valued logic.
- **Hands-On Exercises:** Finding highest-elevation spots dynamically, department enrollment thresholds, and above-average trek durations.

---

### 4.4. Week 4: Transactions, Procedures & Functions

#### Lesson 1: Transaction Management & ACID Properties

- **HTML File:** `Week-04/lesson_01_transaction_management_acid_properties_shareable.html`
- **Core Topics:**
  1. Definition of a database transaction as an atomic unit of execution.
  2. The ACID guarantees:
     - **Atomicity:** All operations succeed or the entire transaction is rolled back (all-or-nothing).
     - **Consistency:** Transactions transition the database from one valid state to another without violating constraints.
     - **Isolation:** Concurrent transactions execute without mutual interference.
     - **Durability:** Committed transactions persist permanently even across power failures.
  3. Core transaction syntax: `START TRANSACTION`, `COMMIT`, `ROLLBACK`.
  4. Managing MySQL's default `AUTOCOMMIT` setting.
  5. Step-by-step atomic banking transfer simulation on `bank_db`: Debiting Account 101 and crediting Account 102 safely.

#### Lesson 2: SAVEPOINTs & Partial Rollbacks

- **HTML File:** `Week-04/lesson_02_savepoints_partial_rollbacks_shareable.html`
- **Core Topics:**
  1. Concept of intermediate transaction checkpoints.
  2. Creating a checkpoint with `SAVEPOINT savepoint_name;`.
  3. Rolling back partial progress to a checkpoint with `ROLLBACK TO SAVEPOINT savepoint_name;`.
  4. Releasing and freeing checkpoint resources with `RELEASE SAVEPOINT savepoint_name;`.
  5. Step-by-step code walkthrough: Discarding invalid transaction log entries while committing preceding valid deposits.

#### Lesson 3: Stored Procedures & Parameters

- **HTML File:** `Week-04/lesson_03_stored_procedures_parameters_shareable.html`
- **Core Topics:**
  1. Architectural benefits of stored procedures: Code reusability, reduced network roundtrips, execution plan caching, and role-based security isolation.
  2. The `DELIMITER //` command: Temporarily reassigning the query statement terminator to allow compound multi-statement blocks.
  3. Stored procedure creation syntax (`CREATE PROCEDURE ... BEGIN ... END`).
  4. Parameter modes:
     - `IN`: Passes data into the procedure (read-only).
     - `OUT`: Returns calculated data back to the calling session.
     - `INOUT`: Passes a value in, allows modification, and returns the modified result.
  5. Invoking procedures using `CALL ProcedureName(...)` and inspecting output session variables (`@total`).

#### Lesson 4: User-Defined Functions (UDF)

- **HTML File:** `Week-04/lesson_04_user_defined_functions_udf_shareable.html`
- **Core Topics:**
  1. Comparison: Stored Procedures vs. Stored Functions (functions return a single scalar value, cannot perform transaction control, and can be invoked directly inside `SELECT` and `WHERE`).
  2. Declaring scalar functions with `RETURNS data_type` and the `DETERMINISTIC` keyword.
  3. Procedural conditional logic (`IF ... ELSEIF ... ELSE ... END IF`).
  4. Invoking custom functions inline in queries (e.g., `SELECT full_name, GetAcademicStanding(gpa) FROM students;`).
  5. Nesting custom functions inside stored procedures for automated reporting.

#### Lesson 5: Temporary Tables & Integrated Capstone

- **HTML File:** `Week-04/lesson_05_temporary_tables_integrated_capstone_shareable.html`
- **Core Topics:**
  1. Definition and session lifecycle of `CREATE TEMPORARY TABLE`.
  2. Isolation: Temporary tables are visible only to the active connection and automatically drop when the session terminates.
  3. Staging multi-pass feature engineering benchmarks in temporary tables.
  4. Combining temporary tables with `INNER JOIN` to compute benchmark comparisons.
  5. The Four-Week Integrated Capstone: Bringing together DDL, DML, multi-table joins, summary aggregations, custom functions, and transaction safety into a unified end-to-end relational data project.

---

## 5. Practical Database Schemas

The curriculum utilizes three real-world, intuitive schemas to teach relational principles without administrative complexity:

```
┌────────────────────────────────────────────────────────────────────────────────────────┐
│                                 CURRICULUM SCHEMAS                                     │
├──────────────────────────┬─────────────────────────────┬───────────────────────────────┤
│ College Administration   │ Nepal Tourism               │ Banking & Transactions        │
│ (`college_db`)           │ (`nepal_tourism`)           │ (`bank_db`)                   │
├──────────────────────────┼─────────────────────────────┼───────────────────────────────┤
│ Primary teaching schema  │ Relational multi-table join │ Transaction management,       │
│ used across Weeks 1–4    │ and geographic query schema │ ACID, and SAVEPOINT safety    │
└──────────────────────────┴─────────────────────────────┴───────────────────────────────┘
```

---

### 4.1. College Administration Schema (`college_db`)

The primary educational database used across Weeks 1, 2, 3, and 4.

```mermaid
erDiagram
    STUDENTS ||--o{ ATTENDANCE : "logs attendance (1:N)"

    STUDENTS {
        int student_id PK "AUTO_INCREMENT"
        varchar full_name "NOT NULL"
        varchar department "NOT NULL"
        decimal gpa "3, 2 (Nullable)"
        int credits_completed "NOT NULL"
        date enrollment_date "NOT NULL"
    }

    ATTENDANCE {
        int attendance_id PK "AUTO_INCREMENT"
        int student_id FK "REFERENCES students(student_id)"
        date attendance_date "NOT NULL"
        enum status "Present, Absent, Late"
    }
```

#### SQL Definition & Starter Dataset

```sql
CREATE DATABASE IF NOT EXISTS college_db;
USE college_db;

-- 1. Students Table (Parent)
CREATE TABLE IF NOT EXISTS students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    department VARCHAR(50) NOT NULL,
    gpa DECIMAL(3, 2) NULL,
    credits_completed INT NOT NULL,
    enrollment_date DATE NOT NULL
);

-- 2. Attendance Table (Child with Foreign Key)
CREATE TABLE IF NOT EXISTS attendance (
    attendance_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    attendance_date DATE NOT NULL,
    status ENUM('Present', 'Absent', 'Late') NOT NULL,
    CONSTRAINT fk_student_attendance
        FOREIGN KEY (student_id) REFERENCES students(student_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- Seed Data: Students
INSERT INTO students (full_name, department, gpa, credits_completed, enrollment_date) VALUES
('Aarav Patel', 'Computing', 3.85, 60, '2023-09-01'),
('Rohit Sharma', 'Business', 3.20, 45, '2024-01-15'),
('Aayush Thapa', 'Computing', NULL, 15, '2024-09-01'),
('Suman Adhikari', 'Engineering', 2.95, 90, '2022-09-01'),
('Prabin Karki', 'Business', 3.40, 60, '2023-09-01'),
('Nischal Gurung', 'Computing', 3.60, 75, '2023-01-15');

-- Seed Data: Attendance
INSERT INTO attendance (student_id, attendance_date, status) VALUES
(1, '2024-10-01', 'Present'),
(1, '2024-10-02', 'Present'),
(2, '2024-10-01', 'Late'),
(2, '2024-10-02', 'Absent'),
(4, '2024-10-01', 'Present'),
(5, '2024-10-01', 'Present'),
(6, '2024-10-01', 'Present');
-- Note: student_id 3 (Aayush Thapa) has zero attendance records, perfect for testing Anti-Joins.
```

---

### 4.2. Nepal Tourism Relational Schema (`nepal_tourism`)

Demonstrates four-table normalized relationships, foreign keys, and analytical travel reporting.

```mermaid
erDiagram
    PROVINCES ||--o{ TOURIST_SPOTS : "contains (1:N)"
    TOURIST_SPOTS ||--o{ TREKKING_ROUTES : "starting point for (1:N)"
    TOURIST_SPOTS ||--o{ HOTELS : "features (1:N)"

    PROVINCES {
        int province_id PK "AUTO_INCREMENT"
        varchar province_name "NOT NULL"
        varchar capital_city "NOT NULL"
    }

    TOURIST_SPOTS {
        int spot_id PK "AUTO_INCREMENT"
        varchar spot_name "NOT NULL"
        int province_id FK "REFERENCES provinces"
        varchar category "Natural, Cultural, Adventure"
        int elevation_m
    }

    TREKKING_ROUTES {
        int route_id PK "AUTO_INCREMENT"
        varchar route_name "NOT NULL"
        int spot_id FK "REFERENCES tourist_spots"
        decimal max_altitude_m "6, 1"
        int duration_days
        enum difficulty_level "Easy, Moderate, Challenging, Demanding"
    }

    HOTELS {
        int hotel_id PK "AUTO_INCREMENT"
        varchar hotel_name "NOT NULL"
        int spot_id FK "REFERENCES tourist_spots"
        int star_rating
        decimal price_per_night_npr "10, 2"
    }
```

#### SQL Definition & Starter Dataset

```sql
CREATE DATABASE IF NOT EXISTS nepal_tourism;
USE nepal_tourism;

CREATE TABLE IF NOT EXISTS provinces (
    province_id INT PRIMARY KEY AUTO_INCREMENT,
    province_name VARCHAR(50) NOT NULL UNIQUE,
    capital_city VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS tourist_spots (
    spot_id INT PRIMARY KEY AUTO_INCREMENT,
    spot_name VARCHAR(100) NOT NULL,
    province_id INT NOT NULL,
    category ENUM('Natural', 'Cultural', 'Adventure') NOT NULL,
    elevation_m INT NOT NULL,
    CONSTRAINT fk_spot_province
        FOREIGN KEY (province_id) REFERENCES provinces(province_id)
);

CREATE TABLE IF NOT EXISTS trekking_routes (
    route_id INT PRIMARY KEY AUTO_INCREMENT,
    route_name VARCHAR(100) NOT NULL,
    spot_id INT NOT NULL,
    max_altitude_m DECIMAL(6, 1) NOT NULL,
    duration_days INT NOT NULL,
    difficulty_level ENUM('Easy', 'Moderate', 'Challenging', 'Demanding') NOT NULL,
    CONSTRAINT fk_route_spot
        FOREIGN KEY (spot_id) REFERENCES tourist_spots(spot_id)
);

CREATE TABLE IF NOT EXISTS hotels (
    hotel_id INT PRIMARY KEY AUTO_INCREMENT,
    hotel_name VARCHAR(100) NOT NULL,
    spot_id INT NOT NULL,
    star_rating INT CHECK (star_rating BETWEEN 1 AND 5),
    price_per_night_npr DECIMAL(10, 2) NOT NULL,
    CONSTRAINT fk_hotel_spot
        FOREIGN KEY (spot_id) REFERENCES tourist_spots(spot_id)
);

-- Seed Data
INSERT INTO provinces (province_name, capital_city) VALUES
('Bagmati Province', 'Hetauda'),
('Gandaki Province', 'Pokhara'),
('Koshi Province', 'Biratnagar');

INSERT INTO tourist_spots (spot_name, province_id, category, elevation_m) VALUES
('Pokhara Lakeside', 2, 'Natural', 822),
('Swayambhunath Stupa', 1, 'Cultural', 1400),
('Namche Bazaar', 3, 'Adventure', 3440),
('Nagarkot', 1, 'Natural', 2175);

INSERT INTO trekking_routes (route_name, spot_id, max_altitude_m, duration_days, difficulty_level) VALUES
('Annapurna Base Camp Trek', 1, 4130.0, 10, 'Moderate'),
('Ghorepani Poon Hill Trek', 1, 3210.0, 5, 'Easy'),
('Everest Base Camp Trek', 3, 5364.0, 14, 'Demanding');

INSERT INTO hotels (hotel_name, spot_id, star_rating, price_per_night_npr) VALUES
('Fishtail Lodge', 1, 4, 18500.00),
('Hotel Barahi', 1, 4, 12000.00),
('Hotel Everest View', 3, 4, 38000.00),
('Club Himalaya', 4, 4, 16000.00);
```

---

### 4.3. Banking & Transaction Schema (`bank_db`)

Used in Week 4 to demonstrate transaction atomicity, balance integrity, and partial rollbacks with `SAVEPOINT`.

```mermaid
erDiagram
    ACCOUNTS {
        int account_id PK
        varchar account_holder "NOT NULL"
        decimal balance "10, 2 (CHECK >= 0)"
    }

    TRANSACTION_LOG {
        int log_id PK "AUTO_INCREMENT"
        varchar action_type "NOT NULL"
        decimal amount "10, 2"
        datetime action_timestamp
    }
```

#### SQL Definition & Starter Dataset

```sql
CREATE DATABASE IF NOT EXISTS bank_db;
USE bank_db;

CREATE TABLE IF NOT EXISTS accounts (
    account_id INT PRIMARY KEY,
    account_holder VARCHAR(100) NOT NULL,
    balance DECIMAL(10, 2) NOT NULL CHECK (balance >= 0.00)
);

CREATE TABLE IF NOT EXISTS transaction_log (
    log_id INT PRIMARY KEY AUTO_INCREMENT,
    action_type VARCHAR(50) NOT NULL,
    amount DECIMAL(10, 2) NOT NULL,
    action_timestamp DATETIME DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO accounts (account_id, account_holder, balance) VALUES
(101, 'Bikash Tamang', 50000.00),
(102, 'Pooja Shrestha', 25000.00),
(103, 'Kiran KC', 1000.00);
```

---

## 5. The 9-Step Logical Order of SQL Operations

While SQL queries are authored starting with the `SELECT` projection keyword, the database engine executes clauses in a strict logical sequence:

```text
  1. FROM         ──► Identifies and loads source tables
  2. JOIN / ON    ──► Evaluates join conditions and connects tables
  3. WHERE        ──► Filters raw individual rows (before grouping)
  4. GROUP BY     ──► Partitions rows into distinct category buckets
  5. HAVING       ──► Filters grouped summary buckets (after aggregation)
  6. SELECT       ──► Evaluates expressions and projects specified columns
  7. DISTINCT     ──► Eliminates duplicate output rows
  8. ORDER BY     ──► Sorts output records (ASC / DESC)
  9. LIMIT/OFFSET ──► Caps output volume and skips pagination offsets
```

> [!IMPORTANT]
> **Key Pedagogical Takeaways for AI Undergraduates:**
>
> 1. **Why aliases fail in `WHERE`:** You cannot filter on an alias defined in `SELECT` (e.g., `SELECT gpa AS score ... WHERE score > 3.0`) because Step 3 (`WHERE`) evaluates before Step 6 (`SELECT`) creates the alias.
> 2. **`WHERE` vs. `HAVING`:** `WHERE` operates on individual raw rows before aggregation. `HAVING` filters aggregated summaries after `GROUP BY`. Aggregate functions (`COUNT`, `AVG`) are strictly forbidden inside `WHERE`.
> 3. **Aliases in `ORDER BY`:** Column aliases _are_ accessible in `ORDER BY` because Step 8 executes after Step 6.

---

## 6. Comprehensive Practical SQL Syntax Reference

### 6.1. DDL: Database & Table Creation

```sql
-- Create and select database
CREATE DATABASE IF NOT EXISTS college_db;
USE college_db;

-- Table definition with constraints
CREATE TABLE IF NOT EXISTS courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_code VARCHAR(10) NOT NULL UNIQUE,
    course_name VARCHAR(100) NOT NULL,
    credits INT NOT NULL DEFAULT 15,
    department VARCHAR(50) NOT NULL
);
```

### 6.2. DML: Safe Insert, Update, and Delete

```sql
-- Single-row and Multi-row Insert
INSERT INTO courses (course_code, course_name, credits, department) VALUES
('ST4004CMD', 'Working with Data', 15, 'Computing'),
('ST4005CMD', 'Programming for AI', 15, 'Computing');

-- Safe UPDATE with WHERE
UPDATE students
SET gpa = 3.90, credits_completed = credits_completed + 15
WHERE student_id = 1;

-- Safe DELETE with WHERE
DELETE FROM attendance
WHERE status = 'Absent' AND attendance_date < '2024-01-01';
```

### 6.3. DQL: Filtering, Logic & Pattern Matching

```sql
-- Logical combinations with strict parentheses
SELECT full_name, department, gpa
FROM students
WHERE (department = 'Computing' OR department = 'Business')
  AND gpa >= 3.50;

-- Inclusive Range
SELECT full_name, gpa
FROM students
WHERE gpa BETWEEN 3.00 AND 3.80;

-- List Membership
SELECT full_name, department
FROM students
WHERE department IN ('Computing', 'Engineering');

-- Wildcard Pattern Matching
SELECT full_name FROM students WHERE full_name LIKE 'A%';     -- Starts with 'A'
SELECT full_name FROM students WHERE full_name LIKE '%Thapa';  -- Ends with 'Thapa'
SELECT full_name FROM students WHERE full_name LIKE '_a%';     -- Second letter is 'a'

-- Correct NULL Handling (Three-Valued Logic)
SELECT full_name, gpa FROM students WHERE gpa IS NULL;
SELECT full_name, gpa FROM students WHERE gpa IS NOT NULL;
```

### 6.4. Sorting, Limiting & Pagination

```sql
-- Multi-column sorting
SELECT department, gpa, full_name
FROM students
ORDER BY department ASC, gpa DESC;

-- Web Pagination Formula: OFFSET = (page_number - 1) * page_size
-- Page 1 (first 3 rows):
SELECT student_id, full_name FROM students ORDER BY student_id ASC LIMIT 3 OFFSET 0;

-- Page 2 (next 3 rows):
SELECT student_id, full_name FROM students ORDER BY student_id ASC LIMIT 3 OFFSET 3;
```

### 6.5. Aggregations & Group Filtering

```sql
-- Departmental summary statistics
SELECT department,
       COUNT(*) AS total_students,
       COUNT(gpa) AS students_with_gpa,
       ROUND(AVG(gpa), 2) AS average_gpa,
       MIN(gpa) AS min_gpa,
       MAX(gpa) AS max_gpa
FROM students
GROUP BY department
HAVING COUNT(*) >= 2
ORDER BY average_gpa DESC;
```

### 6.6. Relational Joins & Anti-Joins

```sql
-- Two-table INNER JOIN
SELECT s.full_name, s.department, a.attendance_date, a.status
FROM students s
INNER JOIN attendance a ON s.student_id = a.student_id
WHERE a.status = 'Present';

-- Four-table Tourism JOIN
SELECT tr.route_name, ts.spot_name, p.province_name, h.hotel_name, h.price_per_night_npr
FROM trekking_routes tr
INNER JOIN tourist_spots ts ON tr.spot_id = ts.spot_id
INNER JOIN provinces p ON ts.province_id = p.province_id
INNER JOIN hotels h ON ts.spot_id = h.spot_id
WHERE tr.difficulty_level = 'Easy';

-- LEFT JOIN Anti-Join: Identify students with ZERO recorded attendance
SELECT s.student_id, s.full_name, s.department
FROM students s
LEFT JOIN attendance a ON s.student_id = a.student_id
WHERE a.attendance_id IS NULL;
```

### 6.7. Subqueries

```sql
-- Scalar subquery: Students with GPA above university average
SELECT full_name, department, gpa
FROM students
WHERE gpa > (SELECT AVG(gpa) FROM students WHERE gpa IS NOT NULL);

-- Multi-row subquery with IN: Tourist spots featuring luxury hotels (>= 15,000 NPR)
SELECT spot_name, elevation_m
FROM tourist_spots
WHERE spot_id IN (
    SELECT spot_id
    FROM hotels
    WHERE price_per_night_npr >= 15000.00
);
```

### 6.8. Basic DCL: User Security & Role-Based Access

```sql
-- Create an analyst account for AI data science students
CREATE USER IF NOT EXISTS 'ai_analyst'@'localhost' IDENTIFIED BY 'StudentSecurePass123!';

-- Grant read-only query access on the college database
GRANT SELECT ON college_db.* TO 'ai_analyst'@'localhost';

-- Apply changes
FLUSH PRIVILEGES;

-- Verify permissions
SHOW GRANTS FOR 'ai_analyst'@'localhost';
```

### 6.9. Transactions & SAVEPOINTs (ACID)

```sql
-- Atomic bank fund transfer (5,000 NPR from Account 101 to Account 102)
START TRANSACTION;

UPDATE accounts
SET balance = balance - 5000.00
WHERE account_id = 101;

UPDATE accounts
SET balance = balance + 5000.00
WHERE account_id = 102;

-- If both operations succeed, commit permanently:
COMMIT;

-- Partial rollback using SAVEPOINT
START TRANSACTION;

INSERT INTO transaction_log (action_type, amount) VALUES ('DEPOSIT', 1000.00);
SAVEPOINT sp_deposit;

INSERT INTO transaction_log (action_type, amount) VALUES ('INVALID_ACTION', -9999.00);

-- Discard invalid record, preserve valid deposit:
ROLLBACK TO SAVEPOINT sp_deposit;
COMMIT;
```

### 6.10. Stored Procedures & User-Defined Functions

```sql
-- Stored Procedure: Department Headcount
DELIMITER //
CREATE PROCEDURE GetDepartmentStudentCount(
    IN dept_name VARCHAR(50),
    OUT student_count INT
)
BEGIN
    SELECT COUNT(*) INTO student_count
    FROM students
    WHERE department = dept_name;
END //
DELIMITER ;

-- Calling the procedure:
CALL GetDepartmentStudentCount('Computing', @total);
SELECT @total AS computing_students;

-- Deterministic Scalar Function: Academic Standing Classification
DELIMITER //
CREATE FUNCTION GetAcademicStanding(student_gpa DECIMAL(3, 2))
RETURNS VARCHAR(30)
DETERMINISTIC
BEGIN
    DECLARE standing VARCHAR(30);
    IF student_gpa IS NULL THEN
        SET standing = 'Pending Evaluation';
    ELSEIF student_gpa >= 3.80 THEN
        SET standing = 'First Class Distinction';
    ELSEIF student_gpa >= 3.20 THEN
        SET standing = 'Upper Second Class';
    ELSE
        SET standing = 'Pass';
    END IF;
    RETURN standing;
END //
DELIMITER ;

-- Calling the function directly within SELECT queries:
SELECT full_name, department, gpa, GetAcademicStanding(gpa) AS academic_standing
FROM students
ORDER BY gpa DESC;
```

### 6.11. Temporary Tables & Feature Staging

```sql
-- Temporary staging table for departmental benchmarks
CREATE TEMPORARY TABLE IF NOT EXISTS temp_dept_benchmarks AS
SELECT department,
       COUNT(*) AS total_enrolled,
       ROUND(AVG(gpa), 2) AS dept_avg_gpa
FROM students
WHERE gpa IS NOT NULL
GROUP BY department;

-- Join temporary benchmarks with individual records
SELECT s.full_name, s.department, s.gpa, b.dept_avg_gpa
FROM students s
INNER JOIN temp_dept_benchmarks b ON s.department = b.department
WHERE s.gpa > b.dept_avg_gpa;

-- Note: Temporary tables automatically drop when the database session terminates.
```

---

## 7. Educational Verification & Workbench Compatibility

All scripts and query patterns in this reference:

- Run natively on **MySQL 8.0 / 8.4 Server** through **MySQL Workbench**.
- Require no non-standard plugins or external extensions.
- Use explicit data types (`DECIMAL` for precision numbers, `ENUM` for fixed categorical domain sets, `AUTO_INCREMENT` for integer surrogate primary keys).
- Form a complete, self-contained educational backbone that instructors can teach from and students can use as an authoritative study companion.
