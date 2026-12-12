
TRUNCATE enrollments, student_phones, courses, instructors, students, departments;

-- 1. Fakültələr (4 ədəd)
INSERT INTO departments (dept_id, dept_name, building) VALUES
(1, 'Kompüter elmləri', 'A korpusu'),
(2, 'Riyaziyyat', 'C korpusu'),
(3, 'İqtisadiyyat', 'B korpusu'),
(4, 'Kimya', 'D korpusu');

-- 2. Müəllimlər (6 ədəd)
INSERT INTO instructors (instructor_id, full_name, dept_id) VALUES
(1, 'R. Həsənov', 1),
(2, 'L. Əliyeva', 2),
(3, 'N. İsmayılov', 1),
(4, 'F. Quliyev', 3),
(5, 'A. Cəfərova', 2),
(6, 'F. Orucova', 4);

-- 3. Tələbələr (15 ədəd)
INSERT INTO students (student_id, full_name, email) VALUES
('S101', 'Aysel Məmmədova', 'aysel@uni.edu'),
('S102', 'Tural Kərimov', 'tural@uni.edu'),
('S103', 'Leyla Hüseynova', 'leyla@uni.edu'),
('S104', 'Çinarə Baxışəliyeva', 'cinare@uni.edu'),
('S105', 'İlkin Ağamalıyev', 'ilkin@uni.edu'),
('S106', 'Hüseyn Rüstəmov', 'huseyn@uni.edu'),
('S107', 'Nəzirə Həsənzadə', 'nezire@uni.edu'),
('S108', 'Rafiq Abuşov', 'rafiq@uni.edu'),
('S109', 'Ülvi Əhədzadə', 'ulvi@uni.edu'),
('S110', 'Nazpəri Hüseynli', 'nazperi@uni.edu'),
('S111', 'Aydan Bəndəliyeva', 'aydan@uni.edu'),
('S112', 'Eşqin Nəsibov', 'esqin@uni.edu'),
('S113', 'Əli Məmmədov', 'ali@uni.edu'),
('S114', 'Fərid Rəsulov', 'ferid@uni.edu'),
('S115', 'Bahar Məhərrəmova', 'bahar@uni.edu');

-- 4. Telefonlar (bəzi tələbələrin 2 nömrəsi var)
INSERT INTO student_phones (student_id, phone) VALUES
('S101', '050-111-2233'),
('S101', '055-444-5566'),
('S102', '070-222-3344'),
('S103', '051-333-4455'),
('S103', '077-666-7788'),
('S104', '051-777-2123'),
('S105', '070-999-2020'),
('S106', '055-666-66-66'),
('S107', '055-444-8877'),
('S107', '051-555-1414'),
('S108', '070-511-1108'),
('S109', '077-332-2211'),
('S110', '050-500-5050'),
('S110', '051-444-6633'),
('S111', '055-777-7777'),
('S111', '070-888-9966'),
('S112', '051-333-4499'),
('S113', '050-550-5055'),
('S114', '070-336-5555'),
('S115', '051-551-5151');


-- 5. Kurslar (10 ədəd)
INSERT INTO courses (course_code, title, credits, dept_id, instructor_id) VALUES
('CS101', 'Proqramlaşdırmaya giriş', 4, 1, 1),
('CS205', 'Verilənlər bazası', 3, 1, 3),
('CS154', 'Kompüterin aparat və proqram təminatı', 3, 1, 3),
('MATH201', 'Xətti cəbr', 3, 2, 2),
('MATH202', 'Riyazi analiz-1', 4, 2, 5),
('MATH304', 'Triqonometrik tənliklər', 2, 2, 5),
('ECON110', 'Mikroiqtisadiyyat', 3, 3, 4),
('KIM206', 'Üzvi reagentlərin analitik kimyada tətbiqi', 3, 4, 6),
('KIM210', 'Kompleks birləşmələr kimyası', 3, 4, 6),
('KIM101', 'Qeyri-üzvi kimya', 4, 4, 6);