-- Student Records System
-- Sample department and course data
-- Run only after schema.sql on a fresh database.

INSERT INTO public.departments
    (department_id, department_name)
VALUES
    (1, 'College of Computing Studies'),
    (2, 'College of Agriculture'),
    (3, 'College of Business Administration'),
    (4, 'College of Education'),
    (5, 'College of Criminal Justice'),
    (6, 'College of Hospitality Management'),
    (7, 'College of Health Sciences')
ON CONFLICT (department_id) DO NOTHING;

INSERT INTO public.course
    (course_id, course_name, department, course_code, department_id)
VALUES
    (1, 'Bachelor of Science in Information Technology', 'College of Computing Studies', 'BSIT', 1),
    (2, 'Bachelor of Science in Computer Science', 'College of Computing Studies', 'BSCS', 1),
    (3, 'Bachelor of Science in Business Administration', 'College of Business Administration', 'BSBA', 3),
    (4, 'Bachelor of Secondary Education', 'College of Education', 'BSEd', 4),
    (5, 'Bachelor of Elementary Education', 'College of Education', 'BEEd', 4),
    (6, 'Bachelor of Science in Hospitality Management', 'College of Hospitality Management', 'BSHM', 6),
    (7, 'Bachelor of Science in Tourism Management', 'College of Hospitality Management', 'BSTM', 6),
    (8, 'Bachelor of Science in Criminology', 'College of Criminal Justice', 'BSCRIM', 5),
    (9, 'Bachelor of Science in Nursing', 'College of Health Sciences', 'BSN', 7),
    (10, 'Bachelor of Science in Agriculture', 'College of Agriculture', 'BSAg', 2)
ON CONFLICT (course_id) DO NOTHING;