SELECT s.last_name, s.first_name, s.birthdate, g.relationship_label, g.phone
FROM students s
JOIN enrollment_class ec ON s.id = ec.student_id
JOIN classes c ON ec.class_id = c.id
LEFT JOIN student_guardian sg ON s.id = sg.student_id
LEFT JOIN guardians g ON sg.guardian_id = g.id
WHERE c.name = '3A' AND c.school_year = '2025-2026'
ORDER BY s.last_name, s.first_name;


SELECT ts.start_datetime, ts.end_datetime, sub.name AS subject, u.last_name AS teacher_name, r.code AS room
FROM timetable_session ts
JOIN classes c ON ts.class_id = c.id
JOIN subjects sub ON ts.subject_id = sub.id
JOIN teachers t ON ts.teacher_id = t.id
JOIN users u ON t.user_id = u.id
JOIN rooms r ON ts.room_id = r.id
WHERE c.name = '3A' AND DATE(ts.start_datetime) = '2025-10-06'
ORDER BY ts.start_datetime;


SELECT ts.start_datetime, c.name AS class_name, sub.name AS subject, r.code AS room
FROM timetable_session ts
JOIN teachers t ON ts.teacher_id = t.id
JOIN users u ON t.user_id = u.id
JOIN classes c ON ts.class_id = c.id
JOIN subjects sub ON ts.subject_id = sub.id
JOIN rooms r ON ts.room_id = r.id
WHERE u.email = 'math@ecole.com' 
AND YEARWEEK(ts.start_datetime, 1) = YEARWEEK('2025-10-06', 1)
ORDER BY ts.start_datetime;


SELECT s.last_name, s.first_name, 
       COUNT(CASE WHEN a.status = 'PRESENT' THEN 1 END) * 100.0 / COUNT(*) AS presence_percentage,
       COUNT(CASE WHEN a.status = 'ABSENT' THEN 1 END) AS nb_absences,
       COUNT(CASE WHEN a.status = 'LATE' THEN 1 END) AS nb_retards
FROM attendance a
JOIN students s ON a.student_id = s.id
JOIN timetable_session ts ON a.session_id = ts.id
WHERE ts.start_datetime BETWEEN '2025-09-01' AND '2025-12-31'
GROUP BY s.id
ORDER BY presence_percentage DESC;


SELECT s.last_name, s.first_name, COUNT(*) AS nb_retards, SUM(a.minutes_late) AS total_minutes
FROM attendance a
JOIN students s ON a.student_id = s.id
WHERE a.status = 'LATE'
GROUP BY s.id
ORDER BY nb_retards DESC, total_minutes DESC
LIMIT 5;


SELECT s.last_name, s.first_name, c.name AS class_name
FROM students s
JOIN enrollment_class ec ON s.id = ec.student_id
JOIN classes c ON ec.class_id = c.id
JOIN assignment a ON c.id = a.class_id
LEFT JOIN submission sub ON (a.id = sub.assignment_id AND s.id = sub.student_id)
WHERE a.title = 'Devoir Maison 1' 
AND NOW() > a.due_datetime 
AND sub.id IS NULL;


SELECT sub.name, AVG(e.grade_value) AS average_grade
FROM evaluation e
JOIN subjects sub ON e.subject_id = sub.id
JOIN students s ON e.student_id = s.id
JOIN enrollment_class ec ON s.id = ec.student_id
JOIN classes c ON ec.class_id = c.id
WHERE c.name = '3A' AND e.grading_period_id = 1
GROUP BY sub.id
ORDER BY average_grade DESC;


SELECT sub.name, COUNT(e.id) AS nb_notes, AVG(e.grade_value) AS average
FROM evaluation e
JOIN subjects sub ON e.subject_id = sub.id
JOIN students s ON e.student_id = s.id
WHERE s.last_name = 'Martin' AND e.grading_period_id = 1
GROUP BY sub.id;


SELECT 
    CASE 
        WHEN grade_value < 5 THEN '[0-5['
        WHEN grade_value < 10 THEN '[5-10['
        WHEN grade_value < 15 THEN '[10-15['
        ELSE '[15-20]'
    END AS tranche,
    COUNT(*) AS effectif
FROM evaluation
WHERE subject_id = 1 AND eval_date = '2025-10-10'
GROUP BY tranche;


SELECT s.last_name, s.first_name, c.name, ts.start_datetime, sub.name
FROM attendance a
JOIN students s ON a.student_id = s.id
JOIN enrollment_class ec ON s.id = ec.student_id
JOIN classes c ON ec.class_id = c.id
JOIN timetable_session ts ON a.session_id = ts.id
JOIN subjects sub ON ts.subject_id = sub.id
LEFT JOIN absence_justification aj ON a.id = aj.attendance_id
WHERE a.status = 'ABSENT' AND aj.id IS NULL;


SELECT s.last_name, ts.start_datetime, aj.type, aj.document_url, DATEDIFF(NOW(), aj.validated_at) AS days_waiting
FROM absence_justification aj
JOIN attendance a ON aj.attendance_id = a.id
JOIN students s ON a.student_id = s.id
JOIN timetable_session ts ON a.session_id = ts.id
WHERE aj.validated_by IS NULL;


SELECT SUM(TIMESTAMPDIFF(HOUR, ts.start_datetime, ts.end_datetime)) AS total_hours
FROM timetable_session ts
JOIN teachers t ON ts.teacher_id = t.id
JOIN users u ON t.user_id = u.id
WHERE u.email = 'math@ecole.com' 
AND ts.start_datetime BETWEEN '2025-09-01' AND '2025-10-31';



SELECT ts.start_datetime, ts.end_datetime 
FROM timetable_session ts
JOIN rooms r ON ts.room_id = r.id
WHERE r.code = 'A101' AND DATE(ts.start_datetime) = '2025-10-06'
ORDER BY ts.start_datetime;


SELECT s.last_name, s.first_name
FROM students s
LEFT JOIN student_guardian sg ON s.id = sg.student_id
WHERE sg.guardian_id IS NULL;


SELECT s.last_name, s.first_name
FROM students s
JOIN enrollment_class ec ON s.id = ec.student_id
JOIN classes c ON ec.class_id = c.id
WHERE c.name = '3A'
AND s.id NOT IN (
    SELECT e.student_id 
    FROM evaluation e 
    JOIN subjects sub ON e.subject_id = sub.id
    WHERE sub.code = 'MATH' AND e.eval_date > DATE_SUB(NOW(), INTERVAL 30 DAY)
);


SELECT s.last_name, sub.submitted_at, sub.grade_value, sub.comment
FROM submission sub
JOIN students s ON sub.student_id = s.id
JOIN assignment a ON sub.assignment_id = a.id
WHERE a.title = 'Devoir Maison 1';


SELECT r.code, r.capacity, COUNT(esa.student_id) AS nb_inscrits, 
       (COUNT(esa.student_id) / r.capacity * 100) AS ratio
FROM exam_room_assignment era
JOIN rooms r ON era.room_id = r.id
LEFT JOIN exam_student_assignment esa ON era.exam_id = esa.exam_id AND era.room_id = esa.room_id
GROUP BY r.id;


SELECT s.last_name, AVG(e.grade_value) AS avg_grade

FROM students s
JOIN evaluation e ON s.id = e.student_id
GROUP BY s.id
HAVING avg_grade < 10;


SELECT sender.username, m.subject, m.sent_at
FROM message_recipient mr
JOIN message m ON mr.message_id = m.id
JOIN users sender ON m.sender_user_id = sender.id
JOIN users recipient ON mr.recipient_user_id = recipient.id
WHERE recipient.username = 'thomas.martin' AND mr.read_at IS NULL
ORDER BY m.sent_at DESC;


SELECT al.created_at, u.username AS auteur, al.action, al.metadata_json
FROM audit_log al
JOIN users u ON al.user_id = u.id
WHERE al.entity = 'evaluation' 

ORDER BY al.created_at DESC;