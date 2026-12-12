-- =====================================================
-- Tələbələrin kurslara qeydiyyatı: verilənlər bazasının sxemi
-- DBMS: PostgreSQL
-- =====================================================

-- Köhnə cədvəlləri silirəm
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS student_phones;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS instructors;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS departments;

-- 1. Fakültələr
CREATE TABLE departments (
    dept_id    INT PRIMARY KEY,
    dept_name  VARCHAR(100) NOT NULL UNIQUE,
    building   VARCHAR(50)  NOT NULL
);

-- 2. Müəllimlər (hər müəllim bir fakültəyə aiddir)
CREATE TABLE instructors (
    instructor_id INT PRIMARY KEY,
    full_name     VARCHAR(100) NOT NULL,
    dept_id       INT NOT NULL,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

-- 3. Tələbələr
CREATE TABLE students (
    student_id VARCHAR(10)  PRIMARY KEY,
    full_name  VARCHAR(100) NOT NULL,
    email      VARCHAR(100) NOT NULL UNIQUE
);

-- 4. Tələbə telefonları 
CREATE TABLE student_phones (
    student_id VARCHAR(10),
    phone      VARCHAR(20),
    PRIMARY KEY (student_id, phone),
    FOREIGN KEY (student_id) REFERENCES students(student_id)
);

-- 5. Kurslar
CREATE TABLE courses (
    course_code   VARCHAR(10)  PRIMARY KEY,
    title         VARCHAR(100) NOT NULL,
    credits       INT NOT NULL CHECK (credits BETWEEN 1 AND 6),
    dept_id       INT NOT NULL,
    instructor_id INT NOT NULL,
    FOREIGN KEY (dept_id)       REFERENCES departments(dept_id),
    FOREIGN KEY (instructor_id) REFERENCES instructors(instructor_id)
);

-- 6. Qeydiyyatlar (tələbə + kurs + semestr birlikdə unikaldır)
CREATE TABLE enrollments (
    student_id  VARCHAR(10),
    course_code VARCHAR(10),
    semester    VARCHAR(20),
    grade       INT CHECK (grade BETWEEN 0 AND 100),
    PRIMARY KEY (student_id, course_code, semester),
    FOREIGN KEY (student_id)  REFERENCES students(student_id),
    FOREIGN KEY (course_code) REFERENCES courses(course_code)
);