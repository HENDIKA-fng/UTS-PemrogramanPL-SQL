SELECT c.name AS community_name, s.student_id, s.full_name, m.joined_at
FROM social.community_members AS m
JOIN social.communities AS c ON m.community_id = c.community_id
JOIN social.students AS s ON m.student_id = s.student_id
WHERE c.name = 'Coding Club'
ORDER BY s.full_name;
