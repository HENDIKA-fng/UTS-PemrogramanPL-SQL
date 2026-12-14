SELECT s.student_id, s.full_name, COUNT(p.post_id) AS post_count
FROM social.students AS s
LEFT JOIN social.posts AS p ON p.student_id = s.student_id
GROUP BY s.student_id, s.full_name
ORDER BY post_count DESC, s.student_id;
