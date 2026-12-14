SELECT p.post_id, s.full_name AS author_name, p.content, p.created_at
FROM social.posts AS p
JOIN social.students AS s ON p.student_id = s.student_id
WHERE p.created_at >= TIMESTAMP '2026-09-12 17:51:00'
ORDER BY p.created_at DESC, p.post_id DESC;

SELECT c.comment_id, p.post_id, p.content AS post_content,
       s.full_name AS commenter_name, c.content AS comment_content, c.created_at
FROM social.comments AS c
JOIN social.posts AS p ON c.post_id = p.post_id
JOIN social.students AS s ON c.student_id = s.student_id
WHERE p.post_id = 1
ORDER BY c.created_at, c.comment_id;

SELECT c.name AS community_name, s.student_id, s.full_name, m.joined_at
FROM social.community_members AS m
JOIN social.communities AS c ON m.community_id = c.community_id
JOIN social.students AS s ON m.student_id = s.student_id
WHERE c.name = 'Coding Club'
ORDER BY s.full_name;

SELECT s.student_id, s.full_name, COUNT(p.post_id) AS post_count
FROM social.students AS s
LEFT JOIN social.posts AS p ON p.student_id = s.student_id
GROUP BY s.student_id, s.full_name
ORDER BY post_count DESC, s.student_id;

SELECT a.full_name AS student_name, b.full_name AS friend_name, f.status
FROM social.friendships AS f
JOIN social.students AS a ON f.student_id = a.student_id
JOIN social.students AS b ON f.friend_id = b.student_id
WHERE f.status = 'accepted'
ORDER BY a.full_name, b.full_name;
