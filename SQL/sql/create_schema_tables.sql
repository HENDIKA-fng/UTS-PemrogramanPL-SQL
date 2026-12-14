BEGIN;
CREATE SCHEMA social;

CREATE TABLE social.students (
    student_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(150) NOT NULL UNIQUE,
    full_name VARCHAR(100) NOT NULL,
    major VARCHAR(100) NOT NULL,
    CONSTRAINT students_username_nonempty CHECK (LENGTH(TRIM(username)) > 0)
);

CREATE TABLE social.communities (
    community_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT NOT NULL,
    CONSTRAINT communities_name_nonempty CHECK (LENGTH(TRIM(name)) > 0)
);

CREATE TABLE social.posts (
    post_id SERIAL PRIMARY KEY,
    student_id INTEGER NOT NULL,
    content TEXT NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT posts_student_fk FOREIGN KEY (student_id)
        REFERENCES social.students(student_id),
    CONSTRAINT posts_content_nonempty CHECK (LENGTH(TRIM(content)) > 0)
);

CREATE TABLE social.comments (
    comment_id SERIAL PRIMARY KEY,
    post_id INTEGER NOT NULL,
    student_id INTEGER NOT NULL,
    content TEXT NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT comments_post_fk FOREIGN KEY (post_id)
        REFERENCES social.posts(post_id),
    CONSTRAINT comments_student_fk FOREIGN KEY (student_id)
        REFERENCES social.students(student_id),
    CONSTRAINT comments_content_nonempty CHECK (LENGTH(TRIM(content)) > 0)
);

CREATE TABLE social.friendships (
    student_id INTEGER NOT NULL,
    friend_id INTEGER NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'pending',
    PRIMARY KEY (student_id, friend_id),
    CONSTRAINT friendships_student_fk FOREIGN KEY (student_id)
        REFERENCES social.students(student_id),
    CONSTRAINT friendships_friend_fk FOREIGN KEY (friend_id)
        REFERENCES social.students(student_id),
    CONSTRAINT friendships_ordered_pair CHECK (student_id < friend_id),
    CONSTRAINT friendships_valid_status
        CHECK (status IN ('pending', 'accepted', 'rejected'))
);

CREATE TABLE social.community_members (
    community_id INTEGER NOT NULL,
    student_id INTEGER NOT NULL,
    joined_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (community_id, student_id),
    CONSTRAINT members_community_fk FOREIGN KEY (community_id)
        REFERENCES social.communities(community_id),
    CONSTRAINT members_student_fk FOREIGN KEY (student_id)
        REFERENCES social.students(student_id)
);
COMMIT;
