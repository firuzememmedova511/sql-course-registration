
-- Q1: Bütün tələbələri ada görə sırala 
SELECT student_id, full_name, email
FROM students
ORDER BY full_name ASC;

-- Q2: Krediti 4 və daha çox olan kurslar
SELECT course_code, title, credits
FROM courses
WHERE credits >= 4;

-- Q3: Adı 'A' hərfi ilə başlayan tələbələr
SELECT student_id, full_name
FROM students
WHERE full_name LIKE 'A%';

-- Q4: Hər qeydiyyat tələbə adı, kurs adı, semestr və qiymətlə
SELECT s.full_name, c.title, e.semester, e.grade
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c  ON e.course_code = c.course_code
ORDER BY s.full_name, e.semester;

-- Q5: Hər kurs müəllim adı və fakültə adı ilə
SELECT c.course_code, c.title, i.full_name AS instructor, d.dept_name
FROM courses c
JOIN instructors i ON c.instructor_id = i.instructor_id
JOIN departments d ON c.dept_id = d.dept_id
ORDER BY c.course_code;

-- Q6: Hər kursdakı tələbə sayı (0 tələbəli kurslar da daxil)
SELECT c.course_code, c.title, COUNT(e.student_id) AS student_count
FROM courses c
LEFT JOIN enrollments e ON c.course_code = e.course_code
GROUP BY c.course_code, c.title
ORDER BY student_count DESC;

-- Q7: Hər kursun orta qiyməti (yalnız ən azı 3 tələbəsi olan kurslar)
SELECT c.course_code, c.title,
       COUNT(e.student_id) AS student_count,
       ROUND(AVG(e.grade), 2) AS avg_grade
FROM courses c
JOIN enrollments e ON c.course_code = e.course_code
GROUP BY c.course_code, c.title
HAVING COUNT(e.student_id) >= 3
ORDER BY avg_grade DESC;

-- Q8: Payız 2026-da 3-dən çox kurs götürən tələbələr
SELECT s.student_id, s.full_name, COUNT(*) AS course_count
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
WHERE e.semester = 'Payız 2026'
GROUP BY s.student_id, s.full_name
HAVING COUNT(*) > 3
ORDER BY course_count DESC;

-- Q9: Orta qiyməti bütün qiymətlərin ümumi ortasından yüksək olan tələbələr
SELECT s.student_id, s.full_name, ROUND(AVG(e.grade), 2) AS avg_grade
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
GROUP BY s.student_id, s.full_name
HAVING AVG(e.grade) > (SELECT AVG(grade) FROM enrollments)
ORDER BY avg_grade DESC;

-- Q10: Payız 2026-da hər tələbənin ümumi krediti (çoxdan aza)
SELECT s.student_id, s.full_name, SUM(c.credits) AS total_credits
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c  ON e.course_code = c.course_code
WHERE e.semester = 'Payız 2026'
GROUP BY s.student_id, s.full_name
ORDER BY total_credits DESC;

-- Q11: UPDATE. S102-nin CS101-dəki qiyməti səhv daxil edilib, 75 olmalıdır
UPDATE enrollments
SET grade = 75
WHERE student_id = 'S102'
  AND course_code = 'CS101'
  AND semester = 'Payız 2026';

-- Q12: DELETE. S103 Yaz 2026-da ECON110 kursundan çıxır
DELETE FROM enrollments
WHERE student_id = 'S103'
  AND course_code = 'ECON110'
  AND semester = 'Yaz 2026';