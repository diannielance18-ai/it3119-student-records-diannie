-- Student Records System
-- Automatically update updated_at when a student record changes

CREATE OR REPLACE FUNCTION public.update_student_updated_at()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS set_student_updated_at
ON public.students;

CREATE TRIGGER set_student_updated_at
BEFORE UPDATE ON public.students
FOR EACH ROW
EXECUTE FUNCTION public.update_student_updated_at();