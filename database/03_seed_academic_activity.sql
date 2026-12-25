-- UniHub Stage 3B: synthetic academic activity, compatible with 01_create_tables.sql.
-- Run ONCE after Stage 3A using Run Script. No DDL, no deletes.
-- Demo snapshot: 2026-11-22 (16 complete weeks from 2026-08-03).
-- 2 additional weeks are PLANNED. No holiday or cancellation calendar is assumed.
-- Group 5 follows supplied timetable for six core courses; other groups simulated.
-- 100-minute labs count as 2 attendance units (demo convention, not official policy).
-- MST and quiz marks published in demo. EST and lab/project marks pending.
-- All student identities and academic activity are synthetic; no real academic claims.
DECLARE
    n NUMBER;
    PROCEDURE assert_count(actual NUMBER, expected NUMBER, label VARCHAR2) IS
    BEGIN
        IF actual <> expected THEN
            RAISE_APPLICATION_ERROR(-20003, label || ': expected ' || expected || ', got ' || actual);
        END IF;
    END;
BEGIN
    SELECT COUNT(*) INTO n FROM STUDENTS;
    assert_count(n, 137, 'STUDENTS precheck');
    SELECT COUNT(*) INTO n FROM COURSE_OFFERINGS;
    assert_count(n, 30, 'COURSE_OFFERINGS precheck');
    SELECT COUNT(*) INTO n FROM TEACHING_ASSIGNMENTS;
    assert_count(n, 60, 'TEACHING_ASSIGNMENTS precheck');
    SELECT COUNT(*) INTO n FROM ENROLLMENTS;
    assert_count(n, 822, 'ENROLLMENTS precheck');
    SELECT COUNT(*) INTO n FROM TIMETABLE;
    assert_count(n, 0, 'TIMETABLE precheck');
    SELECT COUNT(*) INTO n FROM CLASS_SESSIONS;
    assert_count(n, 0, 'CLASS_SESSIONS precheck');
    SELECT COUNT(*) INTO n FROM ATTENDANCE;
    assert_count(n, 0, 'ATTENDANCE precheck');
    SELECT COUNT(*) INTO n FROM ASSESSMENTS;
    assert_count(n, 0, 'ASSESSMENTS precheck');
    SELECT COUNT(*) INTO n FROM MARKS;
    assert_count(n, 0, 'MARKS precheck');
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (1, 1, 'F002', 1, 480, 580, 'LAB', 'DEMO-1-LAB', 2);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (2, 1, 'F001', 1, 580, 630, 'LECTURE', 'DEMO-1-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (3, 6, 'F003', 1, 630, 680, 'LECTURE', 'DEMO-1-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (4, 11, 'F005', 1, 680, 730, 'LECTURE', 'DEMO-1-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (5, 26, 'F011', 1, 730, 780, 'LECTURE', 'DEMO-1-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (6, 16, 'F008', 1, 830, 930, 'LAB', 'DEMO-1-LAB', 2);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (7, 16, 'F007', 1, 980, 1030, 'LECTURE', 'DEMO-1-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (8, 21, 'F010', 2, 480, 580, 'LAB', 'DEMO-1-LAB', 2);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (9, 26, 'F011', 2, 630, 680, 'LECTURE', 'DEMO-1-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (10, 1, 'F001', 2, 830, 880, 'LECTURE', 'DEMO-1-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (11, 21, 'F009', 2, 930, 980, 'LECTURE', 'DEMO-1-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (12, 26, 'F011', 3, 880, 930, 'LECTURE', 'DEMO-1-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (13, 6, 'F003', 3, 930, 980, 'LECTURE', 'DEMO-1-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (14, 16, 'F007', 3, 980, 1030, 'LECTURE', 'DEMO-1-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (15, 21, 'F009', 4, 480, 530, 'LECTURE', 'DEMO-1-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (16, 11, 'F005', 4, 530, 580, 'LECTURE', 'DEMO-1-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (17, 11, 'F006', 4, 580, 680, 'LAB', 'DEMO-1-LAB', 2);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (18, 26, 'F012', 4, 680, 780, 'LAB', 'DEMO-1-LAB', 2);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (19, 1, 'F001', 4, 880, 930, 'LECTURE', 'DEMO-1-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (20, 6, 'F004', 4, 930, 1030, 'LAB', 'DEMO-1-LAB', 2);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (21, 11, 'F005', 5, 480, 530, 'LECTURE', 'DEMO-1-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (22, 16, 'F007', 5, 630, 680, 'LECTURE', 'DEMO-1-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (23, 21, 'F009', 5, 930, 980, 'LECTURE', 'DEMO-1-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (24, 12, 'F006', 1, 480, 580, 'LAB', 'DEMO-2-LAB', 2);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (25, 17, 'F007', 1, 630, 680, 'LECTURE', 'DEMO-2-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (26, 2, 'F001', 1, 680, 730, 'LECTURE', 'DEMO-2-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (27, 22, 'F009', 1, 830, 880, 'LECTURE', 'DEMO-2-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (28, 12, 'F005', 1, 980, 1030, 'LECTURE', 'DEMO-2-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (29, 17, 'F008', 2, 480, 580, 'LAB', 'DEMO-2-LAB', 2);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (30, 17, 'F007', 2, 580, 630, 'LECTURE', 'DEMO-2-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (31, 2, 'F001', 2, 630, 680, 'LECTURE', 'DEMO-2-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (32, 27, 'F011', 2, 730, 780, 'LECTURE', 'DEMO-2-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (33, 12, 'F005', 2, 980, 1030, 'LECTURE', 'DEMO-2-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (34, 7, 'F004', 3, 480, 580, 'LAB', 'DEMO-2-LAB', 2);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (35, 12, 'F005', 3, 580, 630, 'LECTURE', 'DEMO-2-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (36, 2, 'F001', 3, 630, 680, 'LECTURE', 'DEMO-2-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (37, 22, 'F010', 3, 680, 780, 'LAB', 'DEMO-2-LAB', 2);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (38, 17, 'F007', 4, 480, 530, 'LECTURE', 'DEMO-2-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (39, 22, 'F009', 4, 580, 630, 'LECTURE', 'DEMO-2-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (40, 2, 'F002', 4, 630, 730, 'LAB', 'DEMO-2-LAB', 2);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (41, 27, 'F012', 4, 830, 930, 'LAB', 'DEMO-2-LAB', 2);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (42, 27, 'F011', 4, 930, 980, 'LECTURE', 'DEMO-2-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (43, 7, 'F003', 4, 980, 1030, 'LECTURE', 'DEMO-2-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (44, 22, 'F009', 5, 580, 630, 'LECTURE', 'DEMO-2-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (45, 7, 'F003', 5, 680, 730, 'LECTURE', 'DEMO-2-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (46, 27, 'F011', 5, 880, 930, 'LECTURE', 'DEMO-2-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (47, 13, 'F005', 1, 530, 580, 'LECTURE', 'DEMO-3-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (48, 28, 'F012', 1, 580, 680, 'LAB', 'DEMO-3-LAB', 2);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (49, 18, 'F008', 1, 680, 780, 'LAB', 'DEMO-3-LAB', 2);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (50, 23, 'F010', 1, 830, 930, 'LAB', 'DEMO-3-LAB', 2);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (51, 13, 'F005', 2, 480, 530, 'LECTURE', 'DEMO-3-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (52, 3, 'F001', 2, 530, 580, 'LECTURE', 'DEMO-3-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (53, 23, 'F009', 2, 730, 780, 'LECTURE', 'DEMO-3-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (54, 28, 'F011', 2, 880, 930, 'LECTURE', 'DEMO-3-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (55, 23, 'F009', 3, 480, 530, 'LECTURE', 'DEMO-3-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (56, 8, 'F003', 3, 580, 630, 'LECTURE', 'DEMO-3-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (57, 3, 'F001', 3, 680, 730, 'LECTURE', 'DEMO-3-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (58, 8, 'F004', 3, 830, 930, 'LAB', 'DEMO-3-LAB', 2);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (59, 18, 'F007', 3, 930, 980, 'LECTURE', 'DEMO-3-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (60, 13, 'F005', 3, 980, 1030, 'LECTURE', 'DEMO-3-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (61, 8, 'F003', 4, 480, 530, 'LECTURE', 'DEMO-3-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (62, 18, 'F007', 4, 630, 680, 'LECTURE', 'DEMO-3-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (63, 28, 'F011', 4, 680, 730, 'LECTURE', 'DEMO-3-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (64, 23, 'F009', 4, 830, 880, 'LECTURE', 'DEMO-3-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (65, 13, 'F006', 4, 930, 1030, 'LAB', 'DEMO-3-LAB', 2);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (66, 3, 'F002', 5, 480, 580, 'LAB', 'DEMO-3-LAB', 2);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (67, 28, 'F011', 5, 630, 680, 'LECTURE', 'DEMO-3-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (68, 3, 'F001', 5, 830, 880, 'LECTURE', 'DEMO-3-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (69, 18, 'F007', 5, 980, 1030, 'LECTURE', 'DEMO-3-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (70, 29, 'F011', 1, 480, 530, 'LECTURE', 'DEMO-4-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (71, 9, 'F004', 1, 580, 680, 'LAB', 'DEMO-4-LAB', 2);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (72, 4, 'F002', 1, 680, 780, 'LAB', 'DEMO-4-LAB', 2);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (73, 4, 'F001', 1, 880, 930, 'LECTURE', 'DEMO-4-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (74, 24, 'F009', 2, 480, 530, 'LECTURE', 'DEMO-4-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (75, 29, 'F012', 2, 580, 680, 'LAB', 'DEMO-4-LAB', 2);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (76, 19, 'F007', 2, 880, 930, 'LECTURE', 'DEMO-4-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (77, 9, 'F003', 2, 980, 1030, 'LECTURE', 'DEMO-4-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (78, 19, 'F007', 3, 480, 530, 'LECTURE', 'DEMO-4-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (79, 14, 'F005', 3, 530, 580, 'LECTURE', 'DEMO-4-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (80, 24, 'F009', 3, 630, 680, 'LECTURE', 'DEMO-4-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (81, 24, 'F010', 3, 830, 930, 'LAB', 'DEMO-4-LAB', 2);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (82, 4, 'F001', 3, 930, 980, 'LECTURE', 'DEMO-4-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (83, 14, 'F006', 4, 480, 580, 'LAB', 'DEMO-4-LAB', 2);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (84, 29, 'F011', 4, 580, 630, 'LECTURE', 'DEMO-4-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (85, 19, 'F008', 4, 680, 780, 'LAB', 'DEMO-4-LAB', 2);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (86, 14, 'F005', 4, 830, 880, 'LECTURE', 'DEMO-4-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (87, 19, 'F007', 4, 980, 1030, 'LECTURE', 'DEMO-4-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (88, 9, 'F003', 5, 630, 680, 'LECTURE', 'DEMO-4-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (89, 29, 'F011', 5, 680, 730, 'LECTURE', 'DEMO-4-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (90, 24, 'F009', 5, 730, 780, 'LECTURE', 'DEMO-4-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (91, 14, 'F005', 5, 930, 980, 'LECTURE', 'DEMO-4-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (92, 4, 'F001', 5, 980, 1030, 'LECTURE', 'DEMO-4-LECT', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (93, 15, 'F005', 1, 830, 880, 'LECTURE', 'LP106', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (94, 30, 'F011', 1, 930, 980, 'LECTURE', 'LP106', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (95, 5, 'F001', 1, 980, 1030, 'LECTURE', 'LP106', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (96, 20, 'F007', 2, 480, 530, 'LECTURE', 'LP106', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (97, 25, 'F009', 2, 530, 580, 'LECTURE', 'LP106', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (98, 5, 'F002', 2, 680, 780, 'LAB', NULL, 2);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (99, 15, 'F006', 2, 830, 930, 'LAB', 'L101', 2);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (100, 5, 'F001', 3, 480, 530, 'LECTURE', 'LP106', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (101, 20, 'F007', 3, 530, 580, 'LECTURE', 'LP106', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (102, 25, 'F009', 3, 680, 730, 'LECTURE', 'LT401', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (103, 15, 'F005', 3, 830, 880, 'LECTURE', 'LP106', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (104, 10, 'F003', 3, 880, 930, 'LECTURE', 'LP106', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (105, 30, 'F012', 3, 930, 1030, 'LAB', 'L007', 2);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (106, 20, 'F008', 4, 580, 680, 'LAB', NULL, 2);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (107, 25, 'F009', 4, 680, 730, 'LECTURE', 'LP106', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (108, 30, 'F011', 4, 730, 780, 'LECTURE', 'LP106', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (109, 10, 'F004', 4, 830, 930, 'LAB', 'L101', 2);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (110, 20, 'F007', 5, 580, 630, 'LECTURE', 'LP106', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (111, 25, 'F010', 5, 680, 780, 'LAB', 'L101', 2);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (112, 15, 'F005', 5, 830, 880, 'LECTURE', 'LP106', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (113, 5, 'F001', 5, 880, 930, 'LECTURE', 'LP106', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (114, 10, 'F003', 5, 930, 980, 'LECTURE', 'LP106', 1);
    INSERT INTO timetable (timetable_id, offering_id, faculty_id, weekday_no, start_minute, end_minute, session_type, room_no, attendance_units) VALUES (115, 30, 'F011', 5, 980, 1030, 'LECTURE', 'LP106', 1);

    -- Generate 18 weeks of dated sessions from the weekly schedule.
    INSERT INTO class_sessions (session_id, offering_id, timetable_id, faculty_id,
        start_at, end_at, session_type, session_status, attendance_units)
    SELECT (w.week_no - 1) * 115 + t.timetable_id,
           t.offering_id, t.timetable_id, t.faculty_id,
           CAST(a.start_date + (w.week_no - 1) * 7 + t.weekday_no - 1 AS TIMESTAMP)
                + NUMTODSINTERVAL(t.start_minute, 'MINUTE'),
           CAST(a.start_date + (w.week_no - 1) * 7 + t.weekday_no - 1 AS TIMESTAMP)
                + NUMTODSINTERVAL(t.end_minute, 'MINUTE'),
           t.session_type, CASE WHEN w.week_no <= 16 THEN 'HELD' ELSE 'PLANNED' END,
           t.attendance_units
    FROM timetable t JOIN course_offerings o ON o.offering_id = t.offering_id
    JOIN academic_terms a ON a.term_id = o.term_id
    CROSS JOIN (SELECT LEVEL AS week_no FROM dual CONNECT BY LEVEL <= 18) w;

    -- Repeatable synthetic attendance: each enrollment has an individual propensity.
    INSERT INTO attendance (enrollment_id, session_id, offering_id, attendance_status)
    SELECT e.enrollment_id, cs.session_id, e.offering_id,
           CASE WHEN ORA_HASH(TO_CHAR(e.enrollment_id) || ':' || TO_CHAR(cs.session_id), 99, 43)
                 < 58 + ORA_HASH(TO_CHAR(e.enrollment_id), 39, 7)
                THEN 'PRESENT' ELSE 'ABSENT' END
    FROM enrollments e JOIN class_sessions cs ON cs.offering_id = e.offering_id
    WHERE cs.session_status = 'HELD';

    -- 4 assessments per offering; the fourth is either a project or lab evaluation.
    INSERT INTO assessments (assessment_id, offering_id, faculty_id, assessment_name,
                             assessment_type, max_marks, assessment_date)
    SELECT (o.offering_id - 1) * 4 + a.seq, o.offering_id, ta.faculty_id,
           CASE a.seq WHEN 1 THEN 'Mid-Semester Test' WHEN 2 THEN 'End-Semester Test'
                WHEN 3 THEN 'Theory Quiz' ELSE
                    CASE WHEN o.course_code IN ('MCA102','MCA109','MCA207')
                         THEN 'Course Project' ELSE 'Lab Evaluation' END END,
           CASE a.seq WHEN 1 THEN 'MST' WHEN 2 THEN 'EST' WHEN 3 THEN 'QUIZ' ELSE
                    CASE WHEN o.course_code IN ('MCA102','MCA109','MCA207')
                         THEN 'PROJECT' ELSE 'LAB' END END,
           CASE a.seq WHEN 1 THEN 30 WHEN 2 THEN 40 ELSE 15 END,
           CASE a.seq WHEN 1 THEN DATE '2026-09-21' WHEN 2 THEN DATE '2026-12-10'
                      WHEN 3 THEN DATE '2026-11-10' ELSE DATE '2026-11-30' END
    FROM course_offerings o
    CROSS JOIN (SELECT LEVEL AS seq FROM dual CONNECT BY LEVEL <= 4) a
    JOIN teaching_assignments ta ON ta.offering_id = o.offering_id
        AND ta.teaching_role = CASE WHEN a.seq = 4 THEN 'LAB' ELSE 'THEORY' END;

    -- Only published MST and quiz scores; no fictional final grades for ongoing term.
    INSERT INTO marks (enrollment_id, assessment_id, offering_id, marks_obtained)
    SELECT e.enrollment_id, a.assessment_id, e.offering_id,
           LEAST(a.max_marks, ROUND(a.max_marks * (
               0.28 + ORA_HASH(e.student_id, 54, 19) / 100
                    + ORA_HASH(TO_CHAR(e.enrollment_id)||':'||TO_CHAR(a.assessment_id), 20, 31) / 100)))
    FROM enrollments e JOIN assessments a ON a.offering_id = e.offering_id
    WHERE a.assessment_type IN ('MST','QUIZ');

    -- Validate before commit.
    SELECT COUNT(*) INTO n FROM TIMETABLE;
    assert_count(n, 115, 'TIMETABLE postcheck');
    SELECT COUNT(*) INTO n FROM CLASS_SESSIONS;
    assert_count(n, 2070, 'CLASS_SESSIONS postcheck');
    SELECT COUNT(*) INTO n FROM ATTENDANCE;
    assert_count(n, 50416, 'ATTENDANCE postcheck');
    SELECT COUNT(*) INTO n FROM ASSESSMENTS;
    assert_count(n, 120, 'ASSESSMENTS postcheck');
    SELECT COUNT(*) INTO n FROM MARKS;
    assert_count(n, 1644, 'MARKS postcheck');
    SELECT COUNT(*) INTO n FROM marks m JOIN assessments a ON a.assessment_id = m.assessment_id
        WHERE m.marks_obtained > a.max_marks;
    assert_count(n, 0, 'Scores above assessment maximum');
    SELECT COUNT(*) INTO n FROM attendance a JOIN class_sessions s ON s.session_id = a.session_id
        WHERE s.session_status <> 'HELD';
    assert_count(n, 0, 'Attendance for unheld sessions');
    SELECT COUNT(*) INTO n FROM (
        SELECT offering_id FROM assessments GROUP BY offering_id HAVING SUM(max_marks) <> 100
    );
    assert_count(n, 0, 'Assessment schemes not totaling 100');
    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
END;
/

SELECT 'TIMETABLE' AS table_name, COUNT(*) AS row_count FROM timetable
UNION ALL SELECT 'CLASS_SESSIONS', COUNT(*) FROM class_sessions
UNION ALL SELECT 'ATTENDANCE', COUNT(*) FROM attendance
UNION ALL SELECT 'ASSESSMENTS', COUNT(*) FROM assessments
UNION ALL SELECT 'MARKS', COUNT(*) FROM marks;
