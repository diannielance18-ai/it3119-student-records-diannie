-- Student Records System
-- Useful queries for reports and testing

-- 1. Display all students with their course and department
SELECT
    s.student_id,
    s.student_no,
    s.first_name,
    s.last_name,
    s.email,
    s.year_level,
    c.course_code,
    c.course_name,
    d.department_name
FROM public.students s
LEFT JOIN public.course c
    ON s.course_id = c.course_id
LEFT JOIN public.departments d
    ON c.department_id = d.department_id
ORDER BY s.last_name, s.first_name;

-- 2. Count students by course
SELECT
    c.course_code,
    c.course_name,
    COUNT(s.student_id) AS total_students
FROM public.course c
LEFT JOIN public.students s
    ON c.course_id = s.course_id
GROUP BY c.course_id, c.course_code, c.course_name
ORDER BY c.course_code;

-- 3. Search students by name
SELECT *
FROM public.students
WHERE first_name ILIKE '%name%'
   OR last_name ILIKE '%name%';

-- 4. Count all student records
SELECT COUNT(*) AS total_students
FROM public.students;

-- 5. Display students by year level
SELECT
    year_level,
    COUNT(*) AS total_students
FROM public.students
GROUP BY year_level
ORDER BY year_level;