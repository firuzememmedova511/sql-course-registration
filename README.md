# SQL Layihəsi: Tələbələrin kurslara qeydiyyatı

- **Ad, soyad:** Firuzə Məmmədova
- **Tələbə ID:** M2026200720
- **DBMS:** PostgreSQL 19
- **Baza adı:** course_registrations

## Layihə haqqında

Qeydiyyat ofisinin böyük cədvəli normallaşdırdım (1NF, 2NF, 3NF)
 6 cədvəldən ibarət bazaya çevirdim: departments, instructors, students, student_phones, courses, enrollments adlı cədvəllər

## Fayllar

- `normalization.pdf`: normallaşdırma addımları
- `er_diagram.png`: ER diaqramı
- `schema.sql`: cədvəllərin yaradılması
- `data.sql`: nümunə məlumatlar
- `queries.sql`: sorğular (Q1–Q12)

## Necə işlətmək

1. pgAdmin-də boş baza yaradırıq
2. Faylları bu ardıcıllıqla işlədirik:
   1. `schema.sql`
   2. `data.sql`
   3. `queries.sql`