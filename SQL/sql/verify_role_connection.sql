SET ROLE campus_lecturer;
SELECT current_user AS active_role, COUNT(*) AS student_count FROM social.students;
RESET ROLE;
