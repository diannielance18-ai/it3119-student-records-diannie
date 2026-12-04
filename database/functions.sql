-- Student Records System
-- Function to count students by course

CREATE OR REPLACE FUNCTION public.count_students_by_course(
    selected_course_id BIGINT
)
RETURNS BIGINT
LANGUAGE SQL
STABLE
AS $$
    SELECT COUNT(*)
    FROM public.students
    WHERE course_id = selected_course_id;
$$;

-- Function to count all students

CREATE OR REPLACE FUNCTION public.count_all_students()
RETURNS BIGINT
LANGUAGE SQL
STABLE
AS $$
    SELECT COUNT(*)
    FROM public.students;
$$;