SELECT a.full_name AS student_name, b.full_name AS friend_name, f.status
FROM social.friendships AS f
JOIN social.students AS a ON f.student_id = a.student_id
JOIN social.students AS b ON f.friend_id = b.student_id
WHERE f.status = 'accepted'
ORDER BY a.full_name, b.full_name;
