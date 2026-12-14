BEGIN;
INSERT INTO social.students (username, email, full_name, major) VALUES
('alex_morgan', 'alex.morgan@example.com', 'Alex Morgan', 'Computer Science'),
('bella_chen', 'bella.chen@example.com', 'Bella Chen', 'Information Systems'),
('chris_evans', 'chris.evans@example.com', 'Chris Evans', 'Business Management'),
('diana_reed', 'diana.reed@example.com', 'Diana Reed', 'Communication'),
('ethan_park', 'ethan.park@example.com', 'Ethan Park', 'Computer Science'),
('farah_khan', 'farah.khan@example.com', 'Farah Khan', 'Data Science'),
('grace_lee', 'grace.lee@example.com', 'Grace Lee', 'Psychology'),
('henry_adams', 'henry.adams@example.com', 'Henry Adams', 'Engineering'),
('ivy_brooks', 'ivy.brooks@example.com', 'Ivy Brooks', 'Literature'),
('james_wilson', 'james.wilson@example.com', 'James Wilson', 'Economics');

INSERT INTO social.communities (name, description) VALUES
('Coding Club', 'Peer learning and small programming projects.'),
('Data Science Society', 'Data analysis and visualization study sessions.'),
('Campus Photography', 'Photography practice and campus exhibitions.'),
('Debate Circle', 'Weekly public speaking and debate practice.'),
('Green Campus', 'Student projects for a cleaner campus.'),
('Robotics Club', 'Introductory robotics and engineering activities.'),
('Book Exchange', 'A newly formed community for sharing reading recommendations.'),
('Student Entrepreneurs', 'A new group for student business ideas.'),
('Music Collective', 'A new community for collaborative music practice.'),
('Volunteer Network', 'A new group coordinating future volunteer activities.');

INSERT INTO social.posts (student_id, content, created_at) VALUES
(1, 'Who would like to join a SQL study session?', '2026-12-01 09:00:00'),
(2, 'The data visualization workshop is open for registration.', '2026-12-01 10:00:00'),
(3, 'Sharing photographs from our campus exhibition.', '2026-12-02 11:00:00'),
(4, 'Debate practice will be held on Friday afternoon.', '2026-12-03 13:00:00'),
(5, 'A reminder about the campus recycling activity.', '2026-12-04 08:00:00'),
(6, 'I found a useful introductory data science exercise.', '2026-12-05 14:00:00'),
(7, 'Looking for volunteers for the student wellbeing event.', '2026-12-06 15:00:00'),
(8, 'Our robotics team completed a basic sensor project.', '2026-12-07 16:00:00'),
(1, 'SQL practice notes are ready for the next study group.', '2026-12-08 09:30:00'),
(2, 'Thank you to everyone who joined the workshop.', '2026-12-09 10:30:00');

INSERT INTO social.comments (post_id, student_id, content, created_at) VALUES
(1, 2, 'I would like to join the SQL session.', '2026-12-01 09:15:00'),
(1, 3, 'Please share the meeting time.', '2026-12-01 09:20:00'),
(2, 4, 'I have registered for the workshop.', '2026-12-01 10:15:00'),
(2, 5, 'Will there be a practical exercise?', '2026-12-01 10:20:00'),
(3, 6, 'The photographs look interesting.', '2026-12-02 11:15:00'),
(4, 7, 'I will attend the debate practice.', '2026-12-03 13:15:00'),
(5, 8, 'I can help with the recycling activity.', '2026-12-04 08:15:00'),
(6, 1, 'Thank you for sharing the exercise.', '2026-12-05 14:15:00'),
(9, 9, 'These notes will help me study.', '2026-12-08 10:00:00'),
(10, 10, 'I enjoyed the workshop discussion.', '2026-12-09 11:00:00');

INSERT INTO social.friendships (student_id, friend_id, status) VALUES
(1, 2, 'accepted'), (1, 3, 'pending'), (1, 4, 'accepted'),
(2, 3, 'accepted'), (2, 5, 'rejected'), (3, 6, 'accepted'),
(4, 7, 'pending'), (5, 8, 'accepted'), (6, 9, 'accepted'),
(7, 10, 'accepted');

INSERT INTO social.community_members (community_id, student_id, joined_at) VALUES
(1, 1, '2026-11-01 09:00:00'), (1, 2, '2026-11-02 09:00:00'),
(1, 3, '2026-11-03 09:00:00'), (2, 1, '2026-11-04 09:00:00'),
(2, 4, '2026-11-05 09:00:00'), (3, 2, '2026-11-06 09:00:00'),
(3, 5, '2026-11-07 09:00:00'), (4, 6, '2026-11-08 09:00:00'),
(5, 7, '2026-11-09 09:00:00'), (6, 8, '2026-11-10 09:00:00');
COMMIT;
