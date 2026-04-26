-- ============================================================
-- TMS (Training Management System) - Database Setup Script
-- Run this script in MySQL before starting the application
-- ============================================================

-- 1. Create and select the database
CREATE DATABASE IF NOT EXISTS tms_db
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE tms_db;

-- ============================================================
-- 2. Create Tables (Hibernate will auto-create via hbm2ddl=update,
--    but this gives you a clean starting point and seed data)
-- ============================================================

-- Users table
CREATE TABLE IF NOT EXISTS users (
    user_id    INT AUTO_INCREMENT PRIMARY KEY,
    email      VARCHAR(100) NOT NULL UNIQUE,
    password   VARCHAR(255) NOT NULL,
    role       ENUM('ADMIN','INSTRUCTOR','TRAINEE') NOT NULL,
    is_active  TINYINT(1) DEFAULT 1,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Trainees table
CREATE TABLE IF NOT EXISTS trainees (
    trainee_id        INT AUTO_INCREMENT PRIMARY KEY,
    user_id           INT NOT NULL UNIQUE,
    first_name        VARCHAR(50) NOT NULL,
    last_name         VARCHAR(50) NOT NULL,
    birth_date        DATE NOT NULL,
    birth_location    VARCHAR(100) NOT NULL,
    birth_country     VARCHAR(50) NOT NULL,
    birth_city        VARCHAR(50) NOT NULL,
    residence_country VARCHAR(50) NOT NULL,
    residence_city    VARCHAR(50) NOT NULL,
    passport_or_id    VARCHAR(50) NOT NULL UNIQUE,
    id_type           ENUM('PASSPORT','NATIONAL_ID') NOT NULL,
    education_level   ENUM('HIGH_SCHOOL','ASSOCIATE','BACHELOR','MASTER','DOCTORATE','OTHER') NOT NULL,
    attendance_mode   ENUM('ONLINE','FACE_TO_FACE','BLENDED') NOT NULL,
    photograph        VARCHAR(255),
    status            ENUM('ONGOING','COMPLETED','SUSPENDED','ABANDONED') DEFAULT 'ONGOING',
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Instructors table
CREATE TABLE IF NOT EXISTS instructors (
    instructor_id   INT AUTO_INCREMENT PRIMARY KEY,
    user_id         INT NOT NULL UNIQUE,
    first_name      VARCHAR(50) NOT NULL,
    last_name       VARCHAR(50) NOT NULL,
    field_of_interest VARCHAR(100) NOT NULL,
    residence_country VARCHAR(50) NOT NULL,
    photograph      VARCHAR(255),
    biography       TEXT,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Courses table
CREATE TABLE IF NOT EXISTS courses (
    course_id           INT AUTO_INCREMENT PRIMARY KEY,
    course_code         VARCHAR(20) NOT NULL UNIQUE,
    course_name         VARCHAR(150) NOT NULL,
    course_length_hours INT NOT NULL,
    summary             TEXT,
    fee                 DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    instructor_id       INT,
    status              ENUM('NOT_STARTED','ONGOING','COMPLETED') DEFAULT 'NOT_STARTED',
    created_at          DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (instructor_id) REFERENCES instructors(instructor_id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Course Units table
CREATE TABLE IF NOT EXISTS course_units (
    unit_id          INT AUTO_INCREMENT PRIMARY KEY,
    course_id        INT NOT NULL,
    unit_number      INT NOT NULL,
    unit_title       VARCHAR(150) NOT NULL,
    unit_description TEXT,
    FOREIGN KEY (course_id) REFERENCES courses(course_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Materials table
CREATE TABLE IF NOT EXISTS materials (
    material_id INT AUTO_INCREMENT PRIMARY KEY,
    unit_id     INT NOT NULL,
    title       VARCHAR(150) NOT NULL,
    file_path   VARCHAR(255) NOT NULL,
    file_type   VARCHAR(50),
    uploaded_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (unit_id) REFERENCES course_units(unit_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Enrollments table
CREATE TABLE IF NOT EXISTS enrollments (
    enrollment_id      INT AUTO_INCREMENT PRIMARY KEY,
    trainee_id         INT NOT NULL,
    course_id          INT NOT NULL,
    enrolled_at        DATETIME DEFAULT CURRENT_TIMESTAMP,
    completion_granted TINYINT(1) DEFAULT 0,
    completion_date    DATE,
    UNIQUE KEY uq_enrollment (trainee_id, course_id),
    FOREIGN KEY (trainee_id) REFERENCES trainees(trainee_id) ON DELETE CASCADE,
    FOREIGN KEY (course_id)  REFERENCES courses(course_id)  ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Payments table
CREATE TABLE IF NOT EXISTS payments (
    payment_id      INT AUTO_INCREMENT PRIMARY KEY,
    enrollment_id   INT NOT NULL UNIQUE,
    amount          DECIMAL(10,2) NOT NULL,
    payment_date    DATETIME DEFAULT CURRENT_TIMESTAMP,
    payment_status  ENUM('PENDING','PAID','FAILED') DEFAULT 'PENDING',
    transaction_ref VARCHAR(100),
    FOREIGN KEY (enrollment_id) REFERENCES enrollments(enrollment_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Question Bank table
CREATE TABLE IF NOT EXISTS question_bank (
    question_id   INT AUTO_INCREMENT PRIMARY KEY,
    unit_id       INT NOT NULL,
    question_text TEXT NOT NULL,
    question_type ENUM('MULTIPLE_CHOICE','TRUE_FALSE','SHORT_ANSWER') NOT NULL,
    marks         INT NOT NULL DEFAULT 1,
    created_at    DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (unit_id) REFERENCES course_units(unit_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Answer Options table
CREATE TABLE IF NOT EXISTS answer_options (
    option_id   INT AUTO_INCREMENT PRIMARY KEY,
    question_id INT NOT NULL,
    option_text VARCHAR(255) NOT NULL,
    is_correct  TINYINT(1) DEFAULT 0,
    FOREIGN KEY (question_id) REFERENCES question_bank(question_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Quizzes table
CREATE TABLE IF NOT EXISTS quizzes (
    quiz_id     INT AUTO_INCREMENT PRIMARY KEY,
    unit_id     INT NOT NULL,
    title       VARCHAR(150) NOT NULL,
    total_marks INT NOT NULL DEFAULT 0,
    created_at  DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (unit_id) REFERENCES course_units(unit_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Quiz Questions (join table)
CREATE TABLE IF NOT EXISTS quiz_questions (
    quiz_id     INT NOT NULL,
    question_id INT NOT NULL,
    PRIMARY KEY (quiz_id, question_id),
    FOREIGN KEY (quiz_id)     REFERENCES quizzes(quiz_id)       ON DELETE CASCADE,
    FOREIGN KEY (question_id) REFERENCES question_bank(question_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Quiz Submissions table
CREATE TABLE IF NOT EXISTS quiz_submissions (
    submission_id INT AUTO_INCREMENT PRIMARY KEY,
    quiz_id       INT NOT NULL,
    trainee_id    INT NOT NULL,
    score         DECIMAL(6,2) DEFAULT 0,
    submitted_at  DATETIME DEFAULT CURRENT_TIMESTAMP,
    graded_at     DATETIME,
    UNIQUE KEY uq_quiz_sub (quiz_id, trainee_id),
    FOREIGN KEY (quiz_id)    REFERENCES quizzes(quiz_id)    ON DELETE CASCADE,
    FOREIGN KEY (trainee_id) REFERENCES trainees(trainee_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Exams table
CREATE TABLE IF NOT EXISTS exams (
    exam_id          INT AUTO_INCREMENT PRIMARY KEY,
    course_id        INT NOT NULL,
    exam_type        ENUM('CAT','FINAL') NOT NULL,
    title            VARCHAR(150) NOT NULL,
    total_marks      INT NOT NULL DEFAULT 0,
    duration_minutes INT NOT NULL DEFAULT 60,
    created_at       DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (course_id) REFERENCES courses(course_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Exam Questions (join table)
CREATE TABLE IF NOT EXISTS exam_questions (
    exam_id     INT NOT NULL,
    question_id INT NOT NULL,
    PRIMARY KEY (exam_id, question_id),
    FOREIGN KEY (exam_id)     REFERENCES exams(exam_id)          ON DELETE CASCADE,
    FOREIGN KEY (question_id) REFERENCES question_bank(question_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Exam Submissions table
CREATE TABLE IF NOT EXISTS exam_submissions (
    submission_id INT AUTO_INCREMENT PRIMARY KEY,
    exam_id       INT NOT NULL,
    trainee_id    INT NOT NULL,
    score         DECIMAL(6,2) DEFAULT 0,
    submitted_at  DATETIME DEFAULT CURRENT_TIMESTAMP,
    graded_at     DATETIME,
    UNIQUE KEY uq_exam_sub (exam_id, trainee_id),
    FOREIGN KEY (exam_id)    REFERENCES exams(exam_id)      ON DELETE CASCADE,
    FOREIGN KEY (trainee_id) REFERENCES trainees(trainee_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Assignments table
CREATE TABLE IF NOT EXISTS assignments (
    assignment_id    INT AUTO_INCREMENT PRIMARY KEY,
    unit_id          INT NOT NULL,
    title            VARCHAR(150) NOT NULL,
    description      TEXT,
    instructions     TEXT,
    instruction_file VARCHAR(255),
    due_date         DATE,
    created_at       DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (unit_id) REFERENCES course_units(unit_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Assignment Submissions table
CREATE TABLE IF NOT EXISTS assignment_submissions (
    submission_id INT AUTO_INCREMENT PRIMARY KEY,
    assignment_id INT NOT NULL,
    trainee_id    INT NOT NULL,
    file_path     VARCHAR(255) NOT NULL,
    submitted_at  DATETIME DEFAULT CURRENT_TIMESTAMP,
    grade         DECIMAL(6,2),
    feedback      TEXT,
    graded_at     DATETIME,
    UNIQUE KEY uq_asgn_sub (assignment_id, trainee_id),
    FOREIGN KEY (assignment_id) REFERENCES assignments(assignment_id) ON DELETE CASCADE,
    FOREIGN KEY (trainee_id)    REFERENCES trainees(trainee_id)       ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Forum Posts table
CREATE TABLE IF NOT EXISTS forum_posts (
    post_id        INT AUTO_INCREMENT PRIMARY KEY,
    course_id      INT NOT NULL,
    user_id        INT NOT NULL,
    parent_post_id INT,
    title          VARCHAR(200),
    content        TEXT NOT NULL,
    is_moderated   TINYINT(1) DEFAULT 0,
    posted_at      DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (course_id)      REFERENCES courses(course_id) ON DELETE CASCADE,
    FOREIGN KEY (user_id)        REFERENCES users(user_id)     ON DELETE CASCADE,
    FOREIGN KEY (parent_post_id) REFERENCES forum_posts(post_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Suspension Requests table
CREATE TABLE IF NOT EXISTS suspension_requests (
    request_id   INT AUTO_INCREMENT PRIMARY KEY,
    trainee_id   INT NOT NULL,
    course_id    INT NOT NULL,
    reason       TEXT NOT NULL,
    status       ENUM('PENDING','APPROVED','REJECTED') DEFAULT 'PENDING',
    submitted_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    reviewed_at  DATETIME,
    admin_note   TEXT,
    letter_path  VARCHAR(255),
    FOREIGN KEY (trainee_id) REFERENCES trainees(trainee_id) ON DELETE CASCADE,
    FOREIGN KEY (course_id)  REFERENCES courses(course_id)  ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Certificates table
CREATE TABLE IF NOT EXISTS certificates (
    certificate_id INT AUTO_INCREMENT PRIMARY KEY,
    enrollment_id  INT NOT NULL UNIQUE,
    issue_date     DATE NOT NULL,
    file_path      VARCHAR(255),
    FOREIGN KEY (enrollment_id) REFERENCES enrollments(enrollment_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================================
-- 3. Seed Data - Admin User
-- Password: admin123  (BCrypt hashed)
-- ============================================================
INSERT IGNORE INTO users (email, password, role, is_active, created_at)
VALUES (
    'admin@tms.com',
    '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lHHy',
    'ADMIN',
    1,
    NOW()
);

-- ============================================================
-- 4. Optional Sample Data - 2 Demo Courses
-- ============================================================
-- You can uncomment and run these after your first instructor is registered via the Admin panel.

/*
-- Sample instructor user (password: instructor123)
INSERT IGNORE INTO users (email, password, role, is_active)
VALUES ('instructor@tms.com',
        '$2a$10$8K1p/a0dclxnG5IXiHT6Yuy6bE9P0vH.XAhj4mRnKH1BkLUV1p27m',
        'INSTRUCTOR', 1);

INSERT IGNORE INTO instructors (user_id, first_name, last_name, field_of_interest, residence_country, biography)
SELECT user_id, 'John', 'Doe', 'Web Development', 'Rwanda',
       'Experienced software engineer with 10 years in web development.'
FROM users WHERE email = 'instructor@tms.com';

-- Sample courses
INSERT IGNORE INTO courses (course_code, course_name, course_length_hours, summary, fee, status)
VALUES
('WD101', 'Introduction to Web Development', 40,
 'A comprehensive introduction to HTML, CSS, JavaScript and modern web frameworks.', 299.99, 'ONGOING'),
('DS201', 'Data Science Fundamentals', 60,
 'Learn Python, statistics, data visualization and machine learning basics.', 399.99, 'NOT_STARTED');
*/

-- ============================================================
-- Done! You can now start TMS on Tomcat.
-- Login with: admin@tms.com / admin123
-- ============================================================
SELECT 'TMS Database setup complete!' AS Status;
