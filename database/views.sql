-- Student Records System
-- View for student records with course and department details

CREATE OR REPLACE VIEW public.student_records_view AS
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
    ON c.department_id = d.department_id;

-- View for student count by course

CREATE OR REPLACE VIEW public.student_count_by_course AS
SELECT
    c.course_id,
    c.course_code,
    c.course_name,
    COUNT(s.student_id) AS total_students
FROM public.course c
LEFT JOIN public.students s
    ON c.course_id = s.course_id
GROUP BY c.course_id, c.course_code, c.course_name;