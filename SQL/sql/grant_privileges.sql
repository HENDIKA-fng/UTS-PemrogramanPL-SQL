BEGIN;
GRANT CONNECT ON DATABASE campusconnect
TO campus_admin, campus_lecturer, campus_student;
GRANT USAGE ON SCHEMA social
TO campus_admin, campus_lecturer, campus_student;
GRANT SELECT ON ALL TABLES IN SCHEMA social
TO campus_admin, campus_lecturer, campus_student;
GRANT INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA social TO campus_admin;
GRANT INSERT ON social.posts, social.comments, social.friendships, social.community_members
TO campus_student;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA social
TO campus_admin, campus_student;
COMMIT;
