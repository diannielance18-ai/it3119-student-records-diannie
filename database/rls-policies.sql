-- Student Records System
-- RLS policies for authorized class operators
-- Replace both UUID placeholders before running.

ALTER TABLE public.departments ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.course ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.students ENABLE ROW LEVEL SECURITY;

CREATE POLICY class_operator_access
ON public.departments
FOR ALL TO authenticated
USING (
    auth.uid() = ANY (ARRAY[
        'FIRST-OPERATOR-UUID'::UUID,
        'SECOND-OPERATOR-UUID'::UUID
    ])
)
WITH CHECK (
    auth.uid() = ANY (ARRAY[
        'FIRST-OPERATOR-UUID'::UUID,
        'SECOND-OPERATOR-UUID'::UUID
    ])
);