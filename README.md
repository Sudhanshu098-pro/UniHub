# UniHub

**Academic management portal with an AI SQL Copilot and attendance planner**

UniHub brings attendance, marks, timetables and course resources into one portal. A student can check how missing five classes would affect attendance. A faculty member can find students with low attendance and strong exam scores in a single search.

**React · Vite · Node.js · Express · Oracle SQL · PL/SQL · Gemini**

[Features](#features) · [Architecture](#architecture) · [Database design](#database-design) · [Local setup](#local-setup) · [Validation](#validation)

> UniHub is an independent prototype. Attendance and marks are simulated. The application has no live connection to university portals.

## Features

| Portal | What you can do |
| --- | --- |
| Student | Check your profile, courses, results, attendance, timetable and resources. Explore attendance scenarios and ask questions about your records. |
| Faculty | Filter students by marks and attendance, compare assigned subgroups and view teaching schedules. |
| Administrator | Review statistics, directories and course allocations. Create, edit and delete faculty catalogue entries. |

### AI SQL Copilot

A faculty member can ask **“Which students have attendance below 75% and mid-semester test marks above 20?”**

1. The user types the question or reviews a browser-generated voice transcript.
2. Gemini interprets the question as a structured plan with filters and sorting instructions.
3. Express checks the plan against allowed fields and operations. The signed-in account determines which records the query may access.
4. Oracle runs a parameterized, read-only query. The interface displays the results, SQL, parameters and execution time.

For the example above, the backend can build a query like this one.

```sql
SELECT student_name, course_name, attendance_percentage, mst_marks
FROM v_faculty_student_summary
WHERE faculty_id = :faculty_id
  AND attendance_percentage < :attendance
  AND mst_marks > :mst
ORDER BY mst_marks DESC;
```

The session supplies `:faculty_id`. The two filters use `:attendance = 75` and `:mst = 20`. A student can ask “What is my overall attendance?” and see only their own records. Copilot is available to student and faculty accounts.

### Attendance What-If Planner

A student has attended **71 of 80** recorded units. What happens if they miss five more?

| Scenario | Attended | Total | Attendance |
| --- | ---: | ---: | ---: |
| Current | 71 | 80 | 88.75% |
| After missing five units | 71 | 85 | 83.53% |

The planner also calculates how many units a student must attend to reach a target, or how many they can miss while staying above it. It checks the remaining schedule and leaves stored attendance unchanged. A lab can count for multiple units.

```sql
SELECT fn_project_attendance(71, 80, 0, 5) AS projected_attendance
FROM dual;
```

## Architecture

```mermaid
flowchart TD
    A["React + Vite"] <-->|"REST API"| B["Express session and role checks"]
    B --> C["Academic reports and planner"]
    B --> D["Copilot"]
    D <-->|"Question and structured plan"| E["Gemini API"]
    D --> F["Validate plan and build scoped SELECT"]
    F --> G["Oracle connection pool"]
    C --> G
    G <--> H[("Oracle SQL and PL/SQL")]
```

React Router manages portal navigation, Axios sends requests and Recharts displays charts. The Node.js backend uses the Thin mode of `node-oracledb` with pooled connections. Authentication uses scrypt password hashes and HTTP-only session cookies.

## Database design

The baseline demo has **55,494 records across 16 tables**, with six reporting views, three functions, two procedures and four triggers.

| Students | Faculty | Courses | Enrollments | Attendance records | Marks records |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 137 | 12 | 28 | 822 | 50,416 | 1,644 |

A **course offering** connects a course to a term and a student subgroup. Enrollments link students to offerings, while teaching assignments link faculty to offerings.

```mermaid
erDiagram
    COURSES ||--o{ COURSE_OFFERINGS : defines
    ACADEMIC_TERMS ||--o{ COURSE_OFFERINGS : schedules
    SUBGROUPS ||--o{ COURSE_OFFERINGS : receives
    STUDENTS ||--o{ ENROLLMENTS : registers
    COURSE_OFFERINGS ||--o{ ENROLLMENTS : includes
    FACULTY ||--o{ TEACHING_ASSIGNMENTS : teaches
    COURSE_OFFERINGS ||--o{ TEACHING_ASSIGNMENTS : assigns
    COURSE_OFFERINGS ||--o{ CLASS_SESSIONS : holds
    CLASS_SESSIONS ||--o{ ATTENDANCE : tracks
    ENROLLMENTS ||--o{ ATTENDANCE : records
    COURSE_OFFERINGS ||--o{ ASSESSMENTS : includes
    ASSESSMENTS ||--o{ MARKS : receives
    ENROLLMENTS ||--o{ MARKS : earns
```

The diagram shows the core academic relationships. Composite foreign keys ensure an enrollment and its assessment or class session belong to the same offering.

**Reporting accuracy.** Joining 20 attendance rows directly to four assessment rows for one enrollment could produce 80 rows. UniHub aggregates attendance and marks separately before combining them. Unpublished marks remain pending, and missing attendance records stay distinct from recorded absences.

<details>
<summary>Explore the nine PL/SQL objects</summary>

| Type | Object | Purpose |
| --- | --- | --- |
| Function | `fn_project_attendance` | Calculate projected attendance |
| Function | `fn_units_to_target` | Calculate units needed to reach a threshold |
| Function | `fn_max_miss_units` | Calculate maximum theoretical missed units |
| Procedure | `pr_record_marks` | Validate and insert/update assessment scores |
| Procedure | `pr_record_attendance` | Validate and insert/update attendance |
| Trigger | `trg_marks_limit` | Reject scores above maximum marks |
| Trigger | `trg_assessment_max_guard` | Prevent reducing maximum marks below recorded scores |
| Trigger | `trg_attendance_held` | Reject attendance for non-held sessions |
| Trigger | `trg_session_status_guard` | Guard session status changes when attendance exists |

The two procedures leave transaction control to the caller. Their database implementations are present, but faculty-facing marks and attendance editing is not exposed in the current application.

</details>

## Local setup

Use Node.js 22, npm and a fresh Oracle schema with external connectivity. A Gemini key is optional for the standard academic pages. Run the commands below from the repository root, which contains `backend/`, `frontend/` and `database/`.

### 1. Initialize Oracle

Run the following scripts in **script mode**, in order, on a fresh Oracle schema:

| Script | Purpose |
| --- | --- |
| `01_create_tables.sql` | Tables and integrity constraints |
| `02_seed_master_data.sql` | Synthetic master data, offerings and enrollments |
| `03_seed_academic_activity.sql` | Sessions, attendance, marks and timetable |
| `04_seed_users_resources.sql` | Demo user entries and learning resource metadata |
| `05_create_views.sql` | Reporting views |
| `06_plsql_operations.sql` | Functions, procedures and triggers |
| `09_add_demo_enrollment_ids.sql` | Synthetic institutional enrollment identifiers (if supplied) |

The optional `07_test_plsql.sql` and `08_complex_queries.sql` validate database logic and demonstrate advanced queries. Read the script instructions before running them.

If the enrollment-ID migration is not included and the column does not yet exist, apply it once on the **synthetic** schema:

```sql
ALTER TABLE students ADD (
    institution_enrollment_no VARCHAR2(20)
    CONSTRAINT uq_uh_inst_enroll UNIQUE
);

UPDATE students
SET institution_enrollment_no = 'DEMO-' || student_id;

COMMIT;
```

Do not run the private real-student identity mapping script. Do not rerun the entire initialization against an existing populated schema.

### 2. Configure and start the backend

From the repository root, open a terminal:

```bash
cd backend
npm install
```

Create a local `backend/.env` file using your own values:

```dotenv
DB_USER=your_oracle_username
DB_PASSWORD=your_oracle_password
DB_CONNECTION_STRING=your_host:1521/your_service
GEMINI_API_KEY=your_gemini_api_key
GEMINI_MODEL=your_enabled_gemini_model
```

Use the connection string supplied by your Oracle account. Select a model available to your Gemini API project; regular non-AI pages do not require a Gemini API key.

```bash
node server.js
```

The backend normally runs at **http://localhost:5000**. Check **http://localhost:5000/api/health** for database connectivity.

### 3. Start the frontend

In a second terminal, from the repository root:

```bash
cd frontend
npm install
npm run dev
```

Open **http://localhost:3000**, or the exact URL printed by Vite. The Vite proxy forwards `/api` requests to the backend on port 5000. Keep both terminals running.

### 4. Configure local demonstration logins

The sanitized SQL scripts use disabled demo accounts. Skip this step if your local demo accounts are already configured. On your **own synthetic development schema**, first inspect the users:

```sql
SELECT login_name, user_role, is_active
FROM users;
```

Generate a new random password and compatible scrypt hash locally using Node.js:

```bash
node -e "const c=require('node:crypto'); const p=c.randomBytes(18).toString('base64url'); const s=c.randomBytes(16); console.log('Password:',p); console.log('Hash:', ['scrypt',s.toString('hex'),c.scryptSync(p,s,64).toString('hex')].join(String.fromCharCode(36)))"
```

For each demo account you want to activate, generate a separate password/hash pair and update its row using the Oracle worksheet. For example, if the student demo login is `st001`:

```sql
UPDATE users
SET password_hash = 'PASTE_GENERATED_HASH_HERE',
    is_active = 'Y'
WHERE LOWER(login_name) = 'st001';

COMMIT;
```

Use the generated password to sign in. Repeat for the faculty and administrator demo accounts if present. Keep the passwords and hashes private. This is local demo setup, not a public registration flow.

<details>
<summary>Selected REST API endpoints</summary>

| Method | Endpoint | Purpose |
| --- | --- | --- |
| POST | `/api/auth/login` | Authenticate |
| GET | `/api/auth/me` | Restore session |
| POST | `/api/auth/logout` | End session |
| GET | `/api/student/dashboard` | Personal academic overview |
| POST | `/api/student/attendance-planner` | Calculate attendance scenarios |
| GET | `/api/faculty/students` | Scoped student filtering |
| GET | `/api/admin/dashboard` | Database statistics |
| GET / POST | `/api/admin/faculty` | List and create faculty records |
| PATCH / DELETE | `/api/admin/faculty/:id` | Update and delete faculty records |
| POST | `/api/ai/query` | Execute validated academic query |

</details>

## Validation

The original development tests covered all three portal logins, six PL/SQL checks and 15 local Copilot validation checks. The faculty question above returned 19 matching rows in the original demo. Results vary with the dataset and faculty assignments.

To check a fresh installation, open `/api/health`, sign in with a demo student account, and compare the attendance shown on the dashboard with the planner. With Gemini configured, ask “Show my overall attendance” and compare the result with the dashboard.

## Limitations

- Detailed academic activity covers one demonstration term. Thresholds and lab weights are illustrative.
- Copilot supports selected academic questions. Ambiguous wording and browser speech recognition can produce errors.
- Sessions are stored in memory. Restarting the server requires users to sign in again.
- Student registration and faculty editing of marks and attendance remain future work.

## Sharing a demo

Use a separate Oracle schema with fictional students. Excluding local spreadsheets from Git does not remove records already loaded into Oracle. Keep credentials, private identity scripts, real rosters and identifying screenshots out of the repository. Store secrets in backend environment variables.

## Original contributors

Sudhanshu Singh · Mohd Anas · Sumayah Lateef
