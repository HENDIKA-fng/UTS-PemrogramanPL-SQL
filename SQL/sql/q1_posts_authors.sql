SELECT p.post_id, s.full_name AS author_name, p.content, p.created_at
FROM social.posts AS p
JOIN social.students AS s ON p.student_id = s.student_id
WHERE p.created_at >= TIMESTAMP '2026-09-12 17:51:00'
ORDER BY p.created_at DESC, p.post_id DESC;
