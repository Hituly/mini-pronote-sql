-- 20_dml.sql
use appdb;

INSERT INTO users (username, email, password_hash, role) VALUES
('prof_math', 'math@ecole.com', '$2b$hash', 'teacher'),
('prof_hist', 'hist@ecole.com', '$2b$hash', 'teacher'),
('prof_phys', 'phys@ecole.com', '$2b$hash', 'teacher'),
('prof_eng',  'eng@ecole.com',  '$2b$hash', 'teacher'),
('prof_sport','sport@ecole.com','$2b$hash', 'teacher'),
('prof_bio',  'bio@ecole.com',  '$2b$hash', 'teacher'),
('prof_tech', 'tech@ecole.com', '$2b$hash', 'teacher'),
('prof_art',  'art@ecole.com',  '$2b$hash', 'teacher');
('thomas.martin', 'thomas.martin@email.com', 'hash', 'student'),
('lea.bernard', 'lea.bernard@email.com', 'hash', 'student'),
('lucas.dubois', 'lucas.dubois@email.com', 'hash', 'student'),
('emma.petit', 'emma.petit@email.com', 'hash', 'student'),
('hugo.robert', 'hugo.robert@email.com', 'hash', 'student'),
('chloe.richard', 'chloe.richard@email.com', 'hash', 'student'),
('gabriel.durand', 'gabriel.durand@email.com', 'hash', 'student'),
('manon.leroy', 'manon.leroy@email.com', 'hash', 'student'),
('arthur.moreau', 'arthur.moreau@email.com', 'hash', 'student'),
('camille.simon', 'camille.simon@email.com', 'hash', 'student'),
('jules.laurent', 'jules.laurent@email.com', 'hash', 'student'),
('zoe.michel', 'zoe.michel@email.com', 'hash', 'student'),
('raphael.garcia', 'raphael.garcia@email.com', 'hash', 'student'),
('louise.david', 'louise.david@email.com', 'hash', 'student'),
('leo.bertrand', 'leo.bertrand@email.com', 'hash', 'student'),
('sarah.roux', 'sarah.roux@email.com', 'hash', 'student'),
('louis.vincent', 'louis.vincent@email.com', 'hash', 'student'),
('jade.fournier', 'jade.fournier@email.com', 'hash', 'student'),
('ethan.morel', 'ethan.morel@email.com', 'hash', 'student'),
('alice.girard', 'alice.girard@email.com', 'hash', 'student'),
('paul.andre', 'paul.andre@email.com', 'hash', 'student'),
('lina.lefevre', 'lina.lefevre@email.com', 'hash', 'student'),
('nathan.mercier', 'nathan.mercier@email.com', 'hash', 'student'),
('mila.dupont', 'mila.dupont@email.com', 'hash', 'student'),
('sacha.lambert', 'sacha.lambert@email.com', 'hash', 'student'),
('julia.bonnet', 'julia.bonnet@email.com', 'hash', 'student'),
('theo.francois', 'theo.francois@email.com', 'hash', 'student'),
('eva.martinez', 'eva.martinez@email.com', 'hash', 'student'),
('noah.legloan', 'noah.legloan@email.com', 'hash', 'student'),
('lola.gauthier', 'lola.gauthier@email.com', 'hash', 'student'),
('enzo.perrin', 'enzo.perrin@email.com', 'hash', 'student'),
('anna.chevalier', 'anna.chevalier@email.com', 'hash', 'student'),
('mathis.muller', 'mathis.muller@email.com', 'hash', 'student'),
('romane.henry', 'romane.henry@email.com', 'hash', 'student'),
('axel.rousseau', 'axel.rousseau@email.com', 'hash', 'student'),
('elena.nicolas', 'elena.nicolas@email.com', 'hash', 'student'),
('robin.masson', 'robin.masson@email.com', 'hash', 'student'),
('agathe.marie', 'agathe.marie@email.com', 'hash', 'student'),
('maxime.noel', 'maxime.noel@email.com', 'hash', 'student'),
('ines.ferreira', 'ines.ferreira@email.com', 'hash', 'student'),
('antoine.lemaire', 'antoine.lemaire@email.com', 'hash', 'student'),
('clara.bruno', 'clara.bruno@email.com', 'hash', 'student'),
('maelys.blanc', 'maelys.blanc@email.com', 'hash', 'student'),
('valentin.gonzalez', 'valentin.gonzalez@email.com', 'hash', 'student'),
('margaux.lemoine', 'margaux.lemoine@email.com', 'hash', 'student'),
('clement.picard', 'clement.picard@email.com', 'hash', 'student'),
('charlotte.marchand', 'charlotte.marchand@email.com', 'hash', 'student'),
('baptiste.gaillard', 'baptiste.gaillard@email.com', 'hash', 'student'),
('lisa.barbier', 'lisa.barbier@email.com', 'hash', 'student'),
('remi.arnaud', 'remi.arnaud@email.com', 'hash', 'student');


INSERT INTO teachers (user_id, hire_date, phone)
SELECT id, '2020-09-01', CONCAT('+336000000', id) 
FROM users WHERE role = 'teacher';

INSERT INTO subjects (code, name) VALUES
('MATH', 'Mathématiques'),
('HIST', 'Histoire-Géo'),
('PHY', 'Physique-Chimie'),
('ENG', 'Anglais'),
('EPS', 'Éducation Physique'),
('SVT', 'Sciences de la Vie'),
('TECH', 'Technologie'),
('ART', 'Arts Plastiques');

INSERT INTO classes (name, level, school_year, head_teacher_id) VALUES
('3A', '3ème', '2025-2026', (SELECT id FROM teachers LIMIT 1)),
('3B', '3ème', '2025-2026');

INSERT INTO rooms (code, capacity, building) VALUES
('A101', 30, 'Batiment A'),
('A102', 30, 'Batiment A'),
('LABO1', 20, 'Sciences');

INSERT INTO students (user_id, first_name, last_name, birthdate, gender) VALUES
((SELECT id FROM users WHERE username='thomas.martin'), 'Thomas', 'Martin', '2010-01-01', 'M'),
((SELECT id FROM users WHERE username='lea.bernard'), 'Lea', 'Bernard', '2010-02-02', 'F'),
((SELECT id FROM users WHERE username='lucas.dubois'), 'Lucas', 'Dubois', '2010-03-03', 'M'),
((SELECT id FROM users WHERE username='emma.petit'), 'Emma', 'Petit', '2010-04-04', 'F'),
((SELECT id FROM users WHERE username='hugo.robert'), 'Hugo', 'Robert', '2010-05-05', 'M'),
((SELECT id FROM users WHERE username='chloe.richard'), 'Chloe', 'Richard', '2010-06-06', 'F');

INSERT INTO enrollment_class (student_id, class_id, start_date)
SELECT id, (SELECT id FROM classes WHERE name='3A'), '2025-09-01' 
FROM students WHERE id <= 3;

INSERT INTO enrollment_class (student_id, class_id, start_date)
SELECT id, (SELECT id FROM classes WHERE name='3B'), '2025-09-01' 
FROM students WHERE id > 3;

INSERT INTO guardians (user_id, phone, relationship_label) 
VALUES ((SELECT id FROM users WHERE username='parent1'), '0601020304', 'Père');

INSERT INTO student_guardian (student_id, guardian_id, legal_authority, emergency_contact)
VALUES ((SELECT id FROM students WHERE last_name='Martin'), (SELECT id FROM guardians LIMIT 1), 1, 1);

INSERT INTO timetable_session (class_id, subject_id, teacher_id, room_id, start_datetime, end_datetime)
VALUES (
    (SELECT id FROM classes WHERE name='3A'),
    (SELECT id FROM subjects WHERE code='MATH'),
    (SELECT id FROM teachers LIMIT 1),
    (SELECT id FROM rooms WHERE code='A101'),
    '2025-10-06 08:00:00', '2025-10-06 10:00:00'
);

INSERT INTO attendance (session_id, student_id, status, minutes_late, recorded_by)
VALUES
((SELECT id FROM timetable_session LIMIT 1), (SELECT id FROM students WHERE last_name='Martin'), 'PRESENT', 0, 1),
((SELECT id FROM students WHERE last_name='Dubois'), (SELECT id FROM timetable_session LIMIT 1), 'LATE', 15, 1);

INSERT INTO grading_period (name, start_date, end_date, school_year) 
VALUES ('Trimestre 1', '2025-09-01', '2025-12-31', '2025-2026');

INSERT INTO evaluation (student_id, subject_id, teacher_id, eval_type, eval_date, grade_value, grading_period_id)
VALUES ((SELECT id FROM students WHERE last_name='Martin'), (SELECT id FROM subjects WHERE code='MATH'), (SELECT id FROM teachers LIMIT 1), 'DS', '2025-10-10', 15.5, 1);

INSERT INTO assignment (subject_id, class_id, teacher_id, title, due_datetime, publish_datetime)
VALUES ((SELECT id FROM subjects WHERE code='MATH'), (SELECT id FROM classes WHERE name='3A'), (SELECT id FROM teachers LIMIT 1), 'Devoir Maison 1', '2025-10-20 23:59:00', NOW());

INSERT INTO submission (assignment_id, student_id, submitted_at, grade_value)
VALUES ((SELECT id FROM assignment LIMIT 1), (SELECT id FROM students WHERE last_name='Martin'), '2025-10-19 18:00:00', 16.0);