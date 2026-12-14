SELECT 'students' AS table_name, COUNT(*) AS row_count FROM social.students
UNION ALL SELECT 'communities', COUNT(*) FROM social.communities
UNION ALL SELECT 'posts', COUNT(*) FROM social.posts
UNION ALL SELECT 'comments', COUNT(*) FROM social.comments
UNION ALL SELECT 'friendships', COUNT(*) FROM social.friendships
UNION ALL SELECT 'community_members', COUNT(*) FROM social.community_members
ORDER BY table_name;
