SELECT c.comment_id, p.post_id, p.content AS post_content,
       s.full_name AS commenter_name, c.content AS comment_content, c.created_at
FROM social.comments AS c
JOIN social.posts AS p ON c.post_id = p.post_id
JOIN social.students AS s ON c.student_id = s.student_id
WHERE p.post_id = 1
ORDER BY c.created_at, c.comment_id;
