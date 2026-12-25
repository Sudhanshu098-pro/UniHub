-- UniHub Stage 3A: seed 9 existing tables, once only.
-- Synthetic identities; only aggregate group counts and published curriculum reused.
-- Term dates are assumptions. No bridge-course enrollments until eligibility is known.
-- Run as a script. If any insert fails, the block rolls back its inserts.
DECLARE
    n NUMBER;
BEGIN
    SELECT COUNT(*) INTO n FROM PROGRAMMES;
    IF n <> 0 THEN RAISE_APPLICATION_ERROR(-20001, 'PROGRAMMES is not empty; seed aborted'); END IF;
    SELECT COUNT(*) INTO n FROM ACADEMIC_TERMS;
    IF n <> 0 THEN RAISE_APPLICATION_ERROR(-20001, 'ACADEMIC_TERMS is not empty; seed aborted'); END IF;
    SELECT COUNT(*) INTO n FROM SUBGROUPS;
    IF n <> 0 THEN RAISE_APPLICATION_ERROR(-20001, 'SUBGROUPS is not empty; seed aborted'); END IF;
    SELECT COUNT(*) INTO n FROM STUDENTS;
    IF n <> 0 THEN RAISE_APPLICATION_ERROR(-20001, 'STUDENTS is not empty; seed aborted'); END IF;
    SELECT COUNT(*) INTO n FROM COURSES;
    IF n <> 0 THEN RAISE_APPLICATION_ERROR(-20001, 'COURSES is not empty; seed aborted'); END IF;
    SELECT COUNT(*) INTO n FROM FACULTY;
    IF n <> 0 THEN RAISE_APPLICATION_ERROR(-20001, 'FACULTY is not empty; seed aborted'); END IF;
    SELECT COUNT(*) INTO n FROM COURSE_OFFERINGS;
    IF n <> 0 THEN RAISE_APPLICATION_ERROR(-20001, 'COURSE_OFFERINGS is not empty; seed aborted'); END IF;
    SELECT COUNT(*) INTO n FROM TEACHING_ASSIGNMENTS;
    IF n <> 0 THEN RAISE_APPLICATION_ERROR(-20001, 'TEACHING_ASSIGNMENTS is not empty; seed aborted'); END IF;
    SELECT COUNT(*) INTO n FROM ENROLLMENTS;
    IF n <> 0 THEN RAISE_APPLICATION_ERROR(-20001, 'ENROLLMENTS is not empty; seed aborted'); END IF;
    INSERT INTO programmes (programme_id, programme_name, duration_semesters) VALUES ('MCA', 'Master of Computer Applications', 4);
    INSERT INTO academic_terms (term_id, academic_year, term_name, start_date, end_date) VALUES (1, '2026-2027', 'ODD', DATE '2026-08-03', DATE '2026-12-31');
    INSERT INTO subgroups (subgroup_id, programme_id, intake_year, subgroup_code) VALUES (1, 'MCA', 2026, '1MC1');
    INSERT INTO subgroups (subgroup_id, programme_id, intake_year, subgroup_code) VALUES (2, 'MCA', 2026, '1MC2');
    INSERT INTO subgroups (subgroup_id, programme_id, intake_year, subgroup_code) VALUES (3, 'MCA', 2026, '1MC3');
    INSERT INTO subgroups (subgroup_id, programme_id, intake_year, subgroup_code) VALUES (4, 'MCA', 2026, '1MC4');
    INSERT INTO subgroups (subgroup_id, programme_id, intake_year, subgroup_code) VALUES (5, 'MCA', 2026, '1MC5');
    INSERT INTO students (student_id, student_name, subgroup_id)
    SELECT 'ST' || LPAD(TO_CHAR(LEVEL + 0), 3, '0'),
           'Demo Student ' || LPAD(TO_CHAR(LEVEL + 0), 3, '0'), 1
    FROM dual CONNECT BY LEVEL <= 27;
    INSERT INTO students (student_id, student_name, subgroup_id)
    SELECT 'ST' || LPAD(TO_CHAR(LEVEL + 27), 3, '0'),
           'Demo Student ' || LPAD(TO_CHAR(LEVEL + 27), 3, '0'), 2
    FROM dual CONNECT BY LEVEL <= 28;
    INSERT INTO students (student_id, student_name, subgroup_id)
    SELECT 'ST' || LPAD(TO_CHAR(LEVEL + 55), 3, '0'),
           'Demo Student ' || LPAD(TO_CHAR(LEVEL + 55), 3, '0'), 3
    FROM dual CONNECT BY LEVEL <= 27;
    INSERT INTO students (student_id, student_name, subgroup_id)
    SELECT 'ST' || LPAD(TO_CHAR(LEVEL + 82), 3, '0'),
           'Demo Student ' || LPAD(TO_CHAR(LEVEL + 82), 3, '0'), 4
    FROM dual CONNECT BY LEVEL <= 28;
    INSERT INTO students (student_id, student_name, subgroup_id)
    SELECT 'ST' || LPAD(TO_CHAR(LEVEL + 110), 3, '0'),
           'Demo Student ' || LPAD(TO_CHAR(LEVEL + 110), 3, '0'), 5
    FROM dual CONNECT BY LEVEL <= 27;
    INSERT INTO courses (course_code, programme_id, course_name, curriculum_semester, credits, lecture_hours, tutorial_hours, practical_hours, course_type) VALUES ('MCA102', 'MCA', 'Database Management System', 1, 4, 3, 0, 2, 'CORE');
    INSERT INTO courses (course_code, programme_id, course_name, curriculum_semester, credits, lecture_hours, tutorial_hours, practical_hours, course_type) VALUES ('MCA103', 'MCA', 'Operating Systems', 1, 3, 2, 0, 2, 'CORE');
    INSERT INTO courses (course_code, programme_id, course_name, curriculum_semester, credits, lecture_hours, tutorial_hours, practical_hours, course_type) VALUES ('MCA105', 'MCA', 'Data Structures', 1, 4, 3, 0, 2, 'CORE');
    INSERT INTO courses (course_code, programme_id, course_name, curriculum_semester, credits, lecture_hours, tutorial_hours, practical_hours, course_type) VALUES ('MCA302', 'MCA', 'Object-Oriented Programming', 1, 4, 3, 0, 2, 'CORE');
    INSERT INTO courses (course_code, programme_id, course_name, curriculum_semester, credits, lecture_hours, tutorial_hours, practical_hours, course_type) VALUES ('MCA109', 'MCA', 'Data Science Foundation', 1, 4, 3, 0, 2, 'CORE');
    INSERT INTO courses (course_code, programme_id, course_name, curriculum_semester, credits, lecture_hours, tutorial_hours, practical_hours, course_type) VALUES ('MCA207', 'MCA', 'Machine Learning', 1, 4, 3, 0, 2, 'CORE');
    INSERT INTO courses (course_code, programme_id, course_name, curriculum_semester, credits, lecture_hours, tutorial_hours, practical_hours, course_type) VALUES ('MCA107', 'MCA', 'Computer Programming (Bridge Course)', 1, 0, 3, 0, 2, 'BRIDGE');
    INSERT INTO courses (course_code, programme_id, course_name, curriculum_semester, credits, lecture_hours, tutorial_hours, practical_hours, course_type) VALUES ('MCA201', 'MCA', 'Theory of Computation', 2, 3.5, 3, 1, 0, 'CORE');
    INSERT INTO courses (course_code, programme_id, course_name, curriculum_semester, credits, lecture_hours, tutorial_hours, practical_hours, course_type) VALUES ('MCA202', 'MCA', 'Software Engineering', 2, 4, 3, 0, 2, 'CORE');
    INSERT INTO courses (course_code, programme_id, course_name, curriculum_semester, credits, lecture_hours, tutorial_hours, practical_hours, course_type) VALUES ('MCA204', 'MCA', 'Artificial Intelligence', 2, 4, 3, 0, 2, 'CORE');
    INSERT INTO courses (course_code, programme_id, course_name, curriculum_semester, credits, lecture_hours, tutorial_hours, practical_hours, course_type) VALUES ('MCA205', 'MCA', 'Design and Analysis of Algorithms', 2, 4, 3, 0, 2, 'CORE');
    INSERT INTO courses (course_code, programme_id, course_name, curriculum_semester, credits, lecture_hours, tutorial_hours, practical_hours, course_type) VALUES ('MCA108', 'MCA', 'Computer Networks', 2, 3.5, 2, 1, 2, 'CORE');
    INSERT INTO courses (course_code, programme_id, course_name, curriculum_semester, credits, lecture_hours, tutorial_hours, practical_hours, course_type) VALUES ('MCA203', 'MCA', 'Big Data Analytics and Business Intelligence', 3, 4, 3, 0, 2, 'CORE');
    INSERT INTO courses (course_code, programme_id, course_name, curriculum_semester, credits, lecture_hours, tutorial_hours, practical_hours, course_type) VALUES ('MCA303', 'MCA', 'IT Project Management', 3, 4, 3, 0, 2, 'CORE');
    INSERT INTO courses (course_code, programme_id, course_name, curriculum_semester, credits, lecture_hours, tutorial_hours, practical_hours, course_type) VALUES ('MCA312', 'MCA', 'Image and Video Processing', 3, 4, 3, 0, 2, 'CORE');
    INSERT INTO courses (course_code, programme_id, course_name, curriculum_semester, credits, lecture_hours, tutorial_hours, practical_hours, course_type) VALUES ('MCA391', 'MCA', 'Capstone Project', 3, 6, 0, 0, 0, 'PROJECT');
    INSERT INTO courses (course_code, programme_id, course_name, curriculum_semester, credits, lecture_hours, tutorial_hours, practical_hours, course_type) VALUES ('MCA492', 'MCA', 'Project Semester', 4, 15, NULL, NULL, NULL, 'PROJECT');
    INSERT INTO courses (course_code, programme_id, course_name, curriculum_semester, credits, lecture_hours, tutorial_hours, practical_hours, course_type) VALUES ('MCA493', 'MCA', 'Project', 4, 8, 0, 0, 0, 'ALTERNATE');
    INSERT INTO courses (course_code, programme_id, course_name, curriculum_semester, credits, lecture_hours, tutorial_hours, practical_hours, course_type) VALUES ('MCA405', 'MCA', 'Ethical Hacking', 4, 4, 3, 0, 2, 'ALTERNATE');
    INSERT INTO courses (course_code, programme_id, course_name, curriculum_semester, credits, lecture_hours, tutorial_hours, practical_hours, course_type) VALUES ('MCA406', 'MCA', 'Social Network Analysis', 4, 3, 2, 0, 2, 'ALTERNATE');
    INSERT INTO courses (course_code, programme_id, course_name, curriculum_semester, credits, lecture_hours, tutorial_hours, practical_hours, course_type) VALUES ('MCA212', 'MCA', 'Deep Learning', 2, 4, 3, 0, 2, 'ELECTIVE');
    INSERT INTO courses (course_code, programme_id, course_name, curriculum_semester, credits, lecture_hours, tutorial_hours, practical_hours, course_type) VALUES ('MCA208', 'MCA', 'Cryptography and Network Security', 2, 4, 3, 0, 2, 'ELECTIVE');
    INSERT INTO courses (course_code, programme_id, course_name, curriculum_semester, credits, lecture_hours, tutorial_hours, practical_hours, course_type) VALUES ('MCA209', 'MCA', 'Source Code Management', 2, 4, 3, 0, 2, 'ELECTIVE');
    INSERT INTO courses (course_code, programme_id, course_name, curriculum_semester, credits, lecture_hours, tutorial_hours, practical_hours, course_type) VALUES ('MCA213', 'MCA', 'Cloud Computing', 2, 4, 3, 0, 2, 'ELECTIVE');
    INSERT INTO courses (course_code, programme_id, course_name, curriculum_semester, credits, lecture_hours, tutorial_hours, practical_hours, course_type) VALUES ('MCA214', 'MCA', 'Natural Language Processing and Language Models', 3, 4, 3, 0, 2, 'ELECTIVE');
    INSERT INTO courses (course_code, programme_id, course_name, curriculum_semester, credits, lecture_hours, tutorial_hours, practical_hours, course_type) VALUES ('MCA305', 'MCA', 'Secure Coding', 3, 4, 3, 0, 2, 'ELECTIVE');
    INSERT INTO courses (course_code, programme_id, course_name, curriculum_semester, credits, lecture_hours, tutorial_hours, practical_hours, course_type) VALUES ('MCA306', 'MCA', 'Build and Release Management', 3, 4, 3, 0, 2, 'ELECTIVE');
    INSERT INTO courses (course_code, programme_id, course_name, curriculum_semester, credits, lecture_hours, tutorial_hours, practical_hours, course_type) VALUES ('MCA215', 'MCA', 'GPU Computing', 3, 4, 3, 0, 2, 'ELECTIVE');
    INSERT INTO faculty (faculty_id, faculty_name, department) VALUES ('F001', 'Demo Theory Faculty 1', 'CSE');
    INSERT INTO faculty (faculty_id, faculty_name, department) VALUES ('F002', 'Demo Lab Faculty 1', 'CSE');
    INSERT INTO faculty (faculty_id, faculty_name, department) VALUES ('F003', 'Demo Theory Faculty 2', 'CSE');
    INSERT INTO faculty (faculty_id, faculty_name, department) VALUES ('F004', 'Demo Lab Faculty 2', 'CSE');
    INSERT INTO faculty (faculty_id, faculty_name, department) VALUES ('F005', 'Demo Theory Faculty 3', 'CSE');
    INSERT INTO faculty (faculty_id, faculty_name, department) VALUES ('F006', 'Demo Lab Faculty 3', 'CSE');
    INSERT INTO faculty (faculty_id, faculty_name, department) VALUES ('F007', 'Demo Theory Faculty 4', 'CSE');
    INSERT INTO faculty (faculty_id, faculty_name, department) VALUES ('F008', 'Demo Lab Faculty 4', 'CSE');
    INSERT INTO faculty (faculty_id, faculty_name, department) VALUES ('F009', 'Demo Theory Faculty 5', 'CSE');
    INSERT INTO faculty (faculty_id, faculty_name, department) VALUES ('F010', 'Demo Lab Faculty 5', 'CSE');
    INSERT INTO faculty (faculty_id, faculty_name, department) VALUES ('F011', 'Demo Theory Faculty 6', 'CSE');
    INSERT INTO faculty (faculty_id, faculty_name, department) VALUES ('F012', 'Demo Lab Faculty 6', 'CSE');
    INSERT INTO course_offerings (offering_id, course_code, term_id, subgroup_id) VALUES (1, 'MCA102', 1, 1);
    INSERT INTO course_offerings (offering_id, course_code, term_id, subgroup_id) VALUES (2, 'MCA102', 1, 2);
    INSERT INTO course_offerings (offering_id, course_code, term_id, subgroup_id) VALUES (3, 'MCA102', 1, 3);
    INSERT INTO course_offerings (offering_id, course_code, term_id, subgroup_id) VALUES (4, 'MCA102', 1, 4);
    INSERT INTO course_offerings (offering_id, course_code, term_id, subgroup_id) VALUES (5, 'MCA102', 1, 5);
    INSERT INTO course_offerings (offering_id, course_code, term_id, subgroup_id) VALUES (6, 'MCA103', 1, 1);
    INSERT INTO course_offerings (offering_id, course_code, term_id, subgroup_id) VALUES (7, 'MCA103', 1, 2);
    INSERT INTO course_offerings (offering_id, course_code, term_id, subgroup_id) VALUES (8, 'MCA103', 1, 3);
    INSERT INTO course_offerings (offering_id, course_code, term_id, subgroup_id) VALUES (9, 'MCA103', 1, 4);
    INSERT INTO course_offerings (offering_id, course_code, term_id, subgroup_id) VALUES (10, 'MCA103', 1, 5);
    INSERT INTO course_offerings (offering_id, course_code, term_id, subgroup_id) VALUES (11, 'MCA105', 1, 1);
    INSERT INTO course_offerings (offering_id, course_code, term_id, subgroup_id) VALUES (12, 'MCA105', 1, 2);
    INSERT INTO course_offerings (offering_id, course_code, term_id, subgroup_id) VALUES (13, 'MCA105', 1, 3);
    INSERT INTO course_offerings (offering_id, course_code, term_id, subgroup_id) VALUES (14, 'MCA105', 1, 4);
    INSERT INTO course_offerings (offering_id, course_code, term_id, subgroup_id) VALUES (15, 'MCA105', 1, 5);
    INSERT INTO course_offerings (offering_id, course_code, term_id, subgroup_id) VALUES (16, 'MCA302', 1, 1);
    INSERT INTO course_offerings (offering_id, course_code, term_id, subgroup_id) VALUES (17, 'MCA302', 1, 2);
    INSERT INTO course_offerings (offering_id, course_code, term_id, subgroup_id) VALUES (18, 'MCA302', 1, 3);
    INSERT INTO course_offerings (offering_id, course_code, term_id, subgroup_id) VALUES (19, 'MCA302', 1, 4);
    INSERT INTO course_offerings (offering_id, course_code, term_id, subgroup_id) VALUES (20, 'MCA302', 1, 5);
    INSERT INTO course_offerings (offering_id, course_code, term_id, subgroup_id) VALUES (21, 'MCA109', 1, 1);
    INSERT INTO course_offerings (offering_id, course_code, term_id, subgroup_id) VALUES (22, 'MCA109', 1, 2);
    INSERT INTO course_offerings (offering_id, course_code, term_id, subgroup_id) VALUES (23, 'MCA109', 1, 3);
    INSERT INTO course_offerings (offering_id, course_code, term_id, subgroup_id) VALUES (24, 'MCA109', 1, 4);
    INSERT INTO course_offerings (offering_id, course_code, term_id, subgroup_id) VALUES (25, 'MCA109', 1, 5);
    INSERT INTO course_offerings (offering_id, course_code, term_id, subgroup_id) VALUES (26, 'MCA207', 1, 1);
    INSERT INTO course_offerings (offering_id, course_code, term_id, subgroup_id) VALUES (27, 'MCA207', 1, 2);
    INSERT INTO course_offerings (offering_id, course_code, term_id, subgroup_id) VALUES (28, 'MCA207', 1, 3);
    INSERT INTO course_offerings (offering_id, course_code, term_id, subgroup_id) VALUES (29, 'MCA207', 1, 4);
    INSERT INTO course_offerings (offering_id, course_code, term_id, subgroup_id) VALUES (30, 'MCA207', 1, 5);
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (1, 'F001', 'THEORY');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (1, 'F002', 'LAB');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (2, 'F001', 'THEORY');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (2, 'F002', 'LAB');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (3, 'F001', 'THEORY');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (3, 'F002', 'LAB');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (4, 'F001', 'THEORY');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (4, 'F002', 'LAB');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (5, 'F001', 'THEORY');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (5, 'F002', 'LAB');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (6, 'F003', 'THEORY');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (6, 'F004', 'LAB');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (7, 'F003', 'THEORY');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (7, 'F004', 'LAB');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (8, 'F003', 'THEORY');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (8, 'F004', 'LAB');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (9, 'F003', 'THEORY');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (9, 'F004', 'LAB');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (10, 'F003', 'THEORY');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (10, 'F004', 'LAB');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (11, 'F005', 'THEORY');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (11, 'F006', 'LAB');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (12, 'F005', 'THEORY');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (12, 'F006', 'LAB');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (13, 'F005', 'THEORY');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (13, 'F006', 'LAB');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (14, 'F005', 'THEORY');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (14, 'F006', 'LAB');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (15, 'F005', 'THEORY');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (15, 'F006', 'LAB');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (16, 'F007', 'THEORY');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (16, 'F008', 'LAB');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (17, 'F007', 'THEORY');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (17, 'F008', 'LAB');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (18, 'F007', 'THEORY');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (18, 'F008', 'LAB');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (19, 'F007', 'THEORY');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (19, 'F008', 'LAB');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (20, 'F007', 'THEORY');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (20, 'F008', 'LAB');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (21, 'F009', 'THEORY');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (21, 'F010', 'LAB');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (22, 'F009', 'THEORY');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (22, 'F010', 'LAB');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (23, 'F009', 'THEORY');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (23, 'F010', 'LAB');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (24, 'F009', 'THEORY');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (24, 'F010', 'LAB');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (25, 'F009', 'THEORY');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (25, 'F010', 'LAB');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (26, 'F011', 'THEORY');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (26, 'F012', 'LAB');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (27, 'F011', 'THEORY');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (27, 'F012', 'LAB');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (28, 'F011', 'THEORY');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (28, 'F012', 'LAB');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (29, 'F011', 'THEORY');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (29, 'F012', 'LAB');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (30, 'F011', 'THEORY');
    INSERT INTO teaching_assignments (offering_id, faculty_id, teaching_role) VALUES (30, 'F012', 'LAB');
    INSERT INTO enrollments (enrollment_id, student_id, offering_id, enrollment_status, grade_points)
    SELECT ROW_NUMBER() OVER (ORDER BY s.student_id, o.offering_id), s.student_id, o.offering_id, 'ACTIVE', NULL
    FROM students s JOIN course_offerings o ON o.subgroup_id = s.subgroup_id
    WHERE o.term_id = 1;
    SELECT COUNT(*) INTO n FROM PROGRAMMES;
    IF n <> 1 THEN RAISE_APPLICATION_ERROR(-20002, 'PROGRAMMES count mismatch'); END IF;
    SELECT COUNT(*) INTO n FROM ACADEMIC_TERMS;
    IF n <> 1 THEN RAISE_APPLICATION_ERROR(-20002, 'ACADEMIC_TERMS count mismatch'); END IF;
    SELECT COUNT(*) INTO n FROM SUBGROUPS;
    IF n <> 5 THEN RAISE_APPLICATION_ERROR(-20002, 'SUBGROUPS count mismatch'); END IF;
    SELECT COUNT(*) INTO n FROM STUDENTS;
    IF n <> 137 THEN RAISE_APPLICATION_ERROR(-20002, 'STUDENTS count mismatch'); END IF;
    SELECT COUNT(*) INTO n FROM COURSES;
    IF n <> 28 THEN RAISE_APPLICATION_ERROR(-20002, 'COURSES count mismatch'); END IF;
    SELECT COUNT(*) INTO n FROM FACULTY;
    IF n <> 12 THEN RAISE_APPLICATION_ERROR(-20002, 'FACULTY count mismatch'); END IF;
    SELECT COUNT(*) INTO n FROM COURSE_OFFERINGS;
    IF n <> 30 THEN RAISE_APPLICATION_ERROR(-20002, 'COURSE_OFFERINGS count mismatch'); END IF;
    SELECT COUNT(*) INTO n FROM TEACHING_ASSIGNMENTS;
    IF n <> 60 THEN RAISE_APPLICATION_ERROR(-20002, 'TEACHING_ASSIGNMENTS count mismatch'); END IF;
    SELECT COUNT(*) INTO n FROM ENROLLMENTS;
    IF n <> 822 THEN RAISE_APPLICATION_ERROR(-20002, 'ENROLLMENTS count mismatch'); END IF;
    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
END;
/

-- Verify counts after successful execution:
SELECT 'PROGRAMMES' AS table_name, COUNT(*) AS row_count FROM PROGRAMMES
UNION ALL
SELECT 'ACADEMIC_TERMS' AS table_name, COUNT(*) AS row_count FROM ACADEMIC_TERMS
UNION ALL
SELECT 'SUBGROUPS' AS table_name, COUNT(*) AS row_count FROM SUBGROUPS
UNION ALL
SELECT 'STUDENTS' AS table_name, COUNT(*) AS row_count FROM STUDENTS
UNION ALL
SELECT 'COURSES' AS table_name, COUNT(*) AS row_count FROM COURSES
UNION ALL
SELECT 'FACULTY' AS table_name, COUNT(*) AS row_count FROM FACULTY
UNION ALL
SELECT 'COURSE_OFFERINGS' AS table_name, COUNT(*) AS row_count FROM COURSE_OFFERINGS
UNION ALL
SELECT 'TEACHING_ASSIGNMENTS' AS table_name, COUNT(*) AS row_count FROM TEACHING_ASSIGNMENTS
UNION ALL
SELECT 'ENROLLMENTS' AS table_name, COUNT(*) AS row_count FROM ENROLLMENTS;
