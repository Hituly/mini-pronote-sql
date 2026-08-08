-- 10_ddl.sql
-- Minimal demo schema (replace with your full project schema)
CREATE DATABASE IF NOT EXISTS appdb
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE appdb;

CREATE TABLE IF NOT EXISTS users (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(100) NOT NULL UNIQUE,
  email VARCHAR(255) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  status ENUM('active', 'inactive') NOT NULL DEFAULT 'active',
  role ENUM('student', 'teacher', 'guardian', 'admin', 'staff') NOT NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
              ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB
  DEFAULT CHARSET = utf8mb4;


CREATE TABLE IF NOT EXISTS addresses (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  line1 VARCHAR(255) NOT NULL,
  line2 VARCHAR(255) NULL,
  postal_code VARCHAR(10) NOT NULL,
  city VARCHAR(100) NOT NULL,
  country VARCHAR(100) NOT NULL
) ENGINE=InnoDB 
  DEFAULT CHARSET = utf8mb4;


CREATE TABLE IF NOT EXISTS students (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT UNSIGNED UNIQUE NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    birthdate DATE,
    gender ENUM('M', 'F', 'Autre') NOT NULL,
    ine_code VARCHAR(15) NULL,
    address_id BIGINT UNSIGNED NULL,
    medical_notes TEXT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_student_user
        FOREIGN KEY (user_id) REFERENCES users(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_student_address
        FOREIGN KEY (address_id) REFERENCES addresses(id)
        ON DELETE SET NULL
) ENGINE=InnoDB 
  DEFAULT CHARSET = utf8mb4;


CREATE TABLE IF NOT EXISTS guardians (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT UNSIGNED UNIQUE NOT NULL,
    phone VARCHAR(20) NOT NULL,
    address_id BIGINT UNSIGNED NULL,
    relationship_label VARCHAR(50) NOT NULL,

    CONSTRAINT fk_guardian_user
        FOREIGN KEY (user_id) REFERENCES users(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_guardian_address
        FOREIGN KEY (address_id) REFERENCES addresses(id)
        ON DELETE SET NULL
) ENGINE=InnoDB 
  DEFAULT CHARSET = utf8mb4;


CREATE TABLE IF NOT EXISTS student_guardian (
    student_id INT UNSIGNED NOT NULL,
    guardian_id INT UNSIGNED NOT NULL,
    legal_authority BOOLEAN NOT NULL DEFAULT 0,
    emergency_contact BOOLEAN NOT NULL DEFAULT 0,
    notes TEXT NULL,

    PRIMARY KEY (student_id, guardian_id),

    CONSTRAINT fk_sg_student
        FOREIGN KEY (student_id) REFERENCES students(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_sg_guardian
        FOREIGN KEY (guardian_id) REFERENCES guardians(id)
        ON DELETE CASCADE
) ENGINE=InnoDB 
  DEFAULT CHARSET = utf8mb4;

CREATE TABLE IF NOT EXISTS teachers (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT UNSIGNED UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    phone VARCHAR(20) NOT NULL,

    CONSTRAINT fk_teacher_user
        FOREIGN KEY (user_id) REFERENCES users(id)
        ON DELETE CASCADE
) ENGINE=InnoDB 
  DEFAULT CHARSET = utf8mb4;


CREATE TABLE IF NOT EXISTS staff (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT UNSIGNED UNIQUE NOT NULL,
    job_title VARCHAR(100) NOT NULL,

    CONSTRAINT fk_staff_user
        FOREIGN KEY (user_id) REFERENCES users(id)
        ON DELETE CASCADE
) ENGINE=InnoDB 
  DEFAULT CHARSET = utf8mb4;


CREATE TABLE IF NOT EXISTS classes (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    level VARCHAR(50) NOT NULL,
    school_year VARCHAR(20) NOT NULL,
    head_teacher_id INT UNSIGNED NULL,

    CONSTRAINT uq_class_name_year UNIQUE (name, school_year),

    CONSTRAINT fk_class_head_teacher
        FOREIGN KEY (head_teacher_id) REFERENCES teachers(id)
        ON DELETE SET NULL
) ENGINE=InnoDB 
  DEFAULT CHARSET = utf8mb4;


CREATE TABLE IF NOT EXISTS enrollment_class (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    student_id INT UNSIGNED NOT NULL,
    class_id INT UNSIGNED NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NULL,
    status ENUM('active', 'transferred', 'finished') NOT NULL DEFAULT 'active',

    INDEX idx_enrollment_class (student_id, class_id, start_date),

    CONSTRAINT fk_enr_cls_student
        FOREIGN KEY (student_id) REFERENCES students(id)
        ON DELETE CASCADE,
    CONSTRAINT fk_enr_cls_class
        FOREIGN KEY (class_id) REFERENCES classes(id)
        ON DELETE CASCADE
) ENGINE=InnoDB 
  DEFAULT CHARSET = utf8mb4;


CREATE TABLE IF NOT EXISTS subjects (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(32) NOT NULL UNIQUE,
    name VARCHAR(150) NOT NULL,
    description TEXT NULL
) ENGINE=InnoDB 
  DEFAULT CHARSET = utf8mb4;


CREATE TABLE IF NOT EXISTS teacher_subject_class (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    teacher_id INT UNSIGNED NOT NULL,
    subject_id INT UNSIGNED NOT NULL,
    class_id INT UNSIGNED NOT NULL,

    CONSTRAINT uq_teach_sub_class UNIQUE (teacher_id, subject_id, class_id),

    CONSTRAINT fk_tsc_teacher FOREIGN KEY (teacher_id) REFERENCES teachers(id) ON DELETE CASCADE,
    CONSTRAINT fk_tsc_subject FOREIGN KEY (subject_id) REFERENCES subjects(id) ON DELETE CASCADE,
    CONSTRAINT fk_tsc_class   FOREIGN KEY (class_id)   REFERENCES classes(id)  ON DELETE CASCADE
) ENGINE=InnoDB 
  DEFAULT CHARSET = utf8mb4;


CREATE TABLE IF NOT EXISTS rooms (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(20) NOT NULL UNIQUE,
    building VARCHAR(50) NULL,
    capacity INT NOT NULL DEFAULT 0
) ENGINE=InnoDB 
  DEFAULT CHARSET = utf8mb4;


CREATE TABLE IF NOT EXISTS timetable_session (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    class_id INT UNSIGNED NOT NULL,
    subject_id INT UNSIGNED NOT NULL,
    teacher_id INT UNSIGNED NOT NULL,
    room_id INT UNSIGNED NOT NULL,
    start_datetime DATETIME NOT NULL,
    end_datetime DATETIME NOT NULL,
    notes TEXT NULL,

    INDEX idx_session_class (class_id, start_datetime),
    INDEX idx_session_teacher (teacher_id, start_datetime),
    INDEX idx_session_room (room_id, start_datetime),

    CONSTRAINT fk_session_class FOREIGN KEY (class_id) REFERENCES classes(id) ON DELETE RESTRICT,
    CONSTRAINT fk_session_subject FOREIGN KEY (subject_id) REFERENCES subjects(id) ON DELETE RESTRICT,
    CONSTRAINT fk_session_teacher FOREIGN KEY (teacher_id) REFERENCES teachers(id) ON DELETE RESTRICT,
    CONSTRAINT fk_session_room FOREIGN KEY (room_id) REFERENCES rooms(id) ON DELETE RESTRICT
) ENGINE=InnoDB 
  DEFAULT CHARSET = utf8mb4;


CREATE TABLE IF NOT EXISTS attendance (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    session_id BIGINT UNSIGNED NOT NULL,
    student_id INT UNSIGNED NOT NULL,
    status ENUM('PRESENT', 'ABSENT', 'JUSTIFIED', 'LATE') NOT NULL,
    minutes_late INT DEFAULT 0,
    reason TEXT NULL,
    recorded_by BIGINT UNSIGNED NOT NULL,

    CONSTRAINT uq_attendance_session_student UNIQUE (session_id, student_id),

    CONSTRAINT fk_att_session FOREIGN KEY (session_id) REFERENCES timetable_session(id) ON DELETE CASCADE,
    CONSTRAINT fk_att_student FOREIGN KEY (student_id) REFERENCES students(id) ON DELETE CASCADE,
    CONSTRAINT fk_att_recorder FOREIGN KEY (recorded_by) REFERENCES users(id) ON DELETE RESTRICT
) ENGINE=InnoDB 
  DEFAULT CHARSET = utf8mb4;


CREATE TABLE IF NOT EXISTS absence_justification (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    attendance_id BIGINT UNSIGNED NOT NULL,
    type ENUM('medical', 'family', 'other') NOT NULL,
    document_url VARCHAR(255) NULL,
    validated_by INT UNSIGNED NULL,
    validated_at DATETIME NULL,

    CONSTRAINT fk_justif_attendance FOREIGN KEY (attendance_id) REFERENCES attendance(id) ON DELETE CASCADE,
    CONSTRAINT fk_justif_staff FOREIGN KEY (validated_by) REFERENCES staff(id) ON DELETE SET NULL
) ENGINE=InnoDB 
  DEFAULT CHARSET = utf8mb4;


CREATE TABLE IF NOT EXISTS behavior_event (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    student_id INT UNSIGNED NOT NULL,
    event_date DATE NOT NULL,
    type ENUM('POSITIVE', 'NEGATIVE') NOT NULL,
    severity TINYINT UNSIGNED NOT NULL,
    description TEXT NOT NULL,
    recorded_by BIGINT UNSIGNED NOT NULL,

    CONSTRAINT fk_behavior_student FOREIGN KEY (student_id) REFERENCES students(id) ON DELETE CASCADE,
    CONSTRAINT fk_behavior_recorder FOREIGN KEY (recorded_by) REFERENCES users(id) ON DELETE RESTRICT
) ENGINE=InnoDB 
  DEFAULT CHARSET = utf8mb4;


CREATE TABLE IF NOT EXISTS grading_period (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    school_year VARCHAR(20) NOT NULL
) ENGINE=InnoDB 
  DEFAULT CHARSET = utf8mb4;


CREATE TABLE IF NOT EXISTS assignment (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    subject_id INT UNSIGNED NOT NULL,
    class_id INT UNSIGNED NOT NULL,
    teacher_id INT UNSIGNED NOT NULL,
    title VARCHAR(200) NOT NULL,
    description TEXT NULL,
    publish_datetime DATETIME NOT NULL,
    due_datetime DATETIME NOT NULL,

    CONSTRAINT fk_assign_subject FOREIGN KEY (subject_id) REFERENCES subjects(id) ON DELETE RESTRICT,
    CONSTRAINT fk_assign_class FOREIGN KEY (class_id) REFERENCES classes(id) ON DELETE RESTRICT,
    CONSTRAINT fk_assign_teacher FOREIGN KEY (teacher_id) REFERENCES teachers(id) ON DELETE RESTRICT
) ENGINE=InnoDB 
  DEFAULT CHARSET = utf8mb4;


CREATE TABLE IF NOT EXISTS submission (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    assignment_id BIGINT UNSIGNED NOT NULL,
    student_id INT UNSIGNED NOT NULL,
    submitted_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    attachment_url VARCHAR(255) NULL,
    comment TEXT NULL,
    grade_value DECIMAL(5,2) NULL,
    grade_scale DECIMAL(5,2) DEFAULT 20.00,

    CONSTRAINT uq_sub_assign_student UNIQUE (assignment_id, student_id),

    CONSTRAINT fk_sub_assignment FOREIGN KEY (assignment_id) REFERENCES assignment(id) ON DELETE CASCADE,
    CONSTRAINT fk_sub_student FOREIGN KEY (student_id) REFERENCES students(id) ON DELETE CASCADE
) ENGINE=InnoDB 
  DEFAULT CHARSET = utf8mb4;


CREATE TABLE IF NOT EXISTS evaluation (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    student_id INT UNSIGNED NOT NULL,
    subject_id INT UNSIGNED NOT NULL,
    teacher_id INT UNSIGNED NOT NULL,
    grading_period_id INT UNSIGNED NULL,
    eval_type VARCHAR(50) NOT NULL,
    eval_date DATE NOT NULL,
    grade_value DECIMAL(5,2) NOT NULL,
    grade_scale DECIMAL(5,2) DEFAULT 20.00,
    weighting DECIMAL(5,2) DEFAULT 1.00,

    CONSTRAINT fk_eval_student FOREIGN KEY (student_id) REFERENCES students(id) ON DELETE CASCADE,
    CONSTRAINT fk_eval_subject FOREIGN KEY (subject_id) REFERENCES subjects(id) ON DELETE CASCADE,
    CONSTRAINT fk_eval_teacher FOREIGN KEY (teacher_id) REFERENCES teachers(id) ON DELETE CASCADE,
    CONSTRAINT fk_eval_period  FOREIGN KEY (grading_period_id) REFERENCES grading_period(id) ON DELETE SET NULL
) ENGINE=InnoDB 
  DEFAULT CHARSET = utf8mb4;


CREATE TABLE IF NOT EXISTS message (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    sender_user_id BIGINT UNSIGNED NULL,
    subject VARCHAR(200) NULL,
    body TEXT NOT NULL,
    sent_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_msg_sender FOREIGN KEY (sender_user_id) REFERENCES users(id) ON DELETE SET NULL
) ENGINE=InnoDB 
  DEFAULT CHARSET = utf8mb4;


CREATE TABLE IF NOT EXISTS message_recipient (
    message_id BIGINT UNSIGNED NOT NULL,
    recipient_user_id BIGINT UNSIGNED NOT NULL,
    read_at DATETIME NULL,
    is_deleted BOOLEAN NOT NULL DEFAULT 0,

    PRIMARY KEY (message_id, recipient_user_id),

    CONSTRAINT fk_mr_message FOREIGN KEY (message_id) REFERENCES message(id) ON DELETE CASCADE,
    CONSTRAINT fk_mr_recipient FOREIGN KEY (recipient_user_id) REFERENCES users(id) ON DELETE CASCADE
) ENGINE=InnoDB 
  DEFAULT CHARSET = utf8mb4;


CREATE TABLE IF NOT EXISTS announcement (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    target_class_id INT UNSIGNED NULL,
    target_role ENUM('student', 'teacher', 'guardian', 'all') NOT NULL,
    title VARCHAR(200) NOT NULL,
    body TEXT NOT NULL,
    published_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_ann_class FOREIGN KEY (target_class_id) REFERENCES classes(id) ON DELETE SET NULL
) ENGINE=InnoDB 
  DEFAULT CHARSET = utf8mb4;


CREATE TABLE IF NOT EXISTS exam (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    subject_id INT UNSIGNED NOT NULL,
    name VARCHAR(150) NOT NULL,
    date DATE NOT NULL,
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,
    total_points DECIMAL(6,2) NOT NULL,

    CONSTRAINT fk_exam_subject FOREIGN KEY (subject_id) REFERENCES subjects(id) ON DELETE CASCADE
) ENGINE=InnoDB 
  DEFAULT CHARSET = utf8mb4;


CREATE TABLE IF NOT EXISTS exam_room_assignment (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    exam_id BIGINT UNSIGNED NOT NULL,
    room_id INT UNSIGNED NOT NULL,
    supervisor_teacher_id INT UNSIGNED NULL,

    CONSTRAINT fk_era_exam FOREIGN KEY (exam_id) REFERENCES exam(id) ON DELETE CASCADE,
    CONSTRAINT fk_era_room FOREIGN KEY (room_id) REFERENCES rooms(id) ON DELETE CASCADE,
    CONSTRAINT fk_era_supervisor FOREIGN KEY (supervisor_teacher_id) REFERENCES teachers(id) ON DELETE SET NULL
) ENGINE=InnoDB 
  DEFAULT CHARSET = utf8mb4;


CREATE TABLE IF NOT EXISTS exam_student_assignment (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    exam_id BIGINT UNSIGNED NOT NULL,
    student_id INT UNSIGNED NOT NULL,
    room_id INT UNSIGNED NOT NULL,
    seat_number INT NULL,

    CONSTRAINT uq_exam_student UNIQUE (exam_id, student_id),

    CONSTRAINT fk_esa_exam FOREIGN KEY (exam_id) REFERENCES exam(id) ON DELETE CASCADE,
    CONSTRAINT fk_esa_student FOREIGN KEY (student_id) REFERENCES students(id) ON DELETE CASCADE,
    CONSTRAINT fk_esa_room FOREIGN KEY (room_id) REFERENCES rooms(id) ON DELETE CASCADE
) ENGINE=InnoDB 
  DEFAULT CHARSET = utf8mb4;


CREATE TABLE IF NOT EXISTS file_attachment (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    owner_user_id BIGINT UNSIGNED NOT NULL,
    url VARCHAR(500) NOT NULL,
    mime_type VARCHAR(100) NULL,
    size_bytes BIGINT UNSIGNED NULL,
    linked_type ENUM('assignment', 'submission', 'absence_justification', 'announcement', 'message') NOT NULL,
    linked_id BIGINT UNSIGNED NOT NULL,

    INDEX idx_file_link (linked_type, linked_id),
    CONSTRAINT fk_file_owner FOREIGN KEY (owner_user_id) REFERENCES users(id) ON DELETE CASCADE
) ENGINE=InnoDB 
  DEFAULT CHARSET = utf8mb4;


CREATE TABLE IF NOT EXISTS notification (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT UNSIGNED NOT NULL,
    type VARCHAR(50) NOT NULL,
    payload_json JSON NOT NULL,
    channel ENUM('email', 'in_app', 'sms') NOT NULL DEFAULT 'in_app',
    sent_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_notif_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
) ENGINE=InnoDB 
  DEFAULT CHARSET = utf8mb4;


CREATE TABLE IF NOT EXISTS audit_log (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT UNSIGNED NULL,
    action VARCHAR(50) NOT NULL,
    entity VARCHAR(50) NOT NULL,
    entity_id BIGINT UNSIGNED NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    metadata_json JSON NULL,

    INDEX idx_audit_entity (entity, entity_id),
    INDEX idx_audit_user_date (user_id, created_at),

    CONSTRAINT fk_audit_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL
) ENGINE=InnoDB 
  DEFAULT CHARSET = utf8mb4;