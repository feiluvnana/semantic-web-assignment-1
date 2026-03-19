CREATE TABLE IF NOT EXISTS "users" (
    "uid" VARCHAR(50) PRIMARY KEY NOT NULL,
    "email" VARCHAR(100) NOT NULL UNIQUE,
    "password" VARCHAR(255) NOT NULL,
    "name" VARCHAR(50) NOT NULL,
    "avatar" VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS "posts" (
    "pid" VARCHAR(50) PRIMARY KEY NOT NULL,
    "uid" VARCHAR(50) NOT NULL,
    "title" VARCHAR(255) NOT NULL,
    "content" CLOB NOT NULL,
    CONSTRAINT fk_post_user FOREIGN KEY ("uid") REFERENCES "users"("uid") ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS "comments" (
    "cid" VARCHAR(50) PRIMARY KEY NOT NULL,
    "uid" VARCHAR(50) NOT NULL,
    "pid" VARCHAR(50) NOT NULL,
    "content" CLOB NOT NULL,
    CONSTRAINT fk_comment_user FOREIGN KEY ("uid") REFERENCES "users"("uid") ON DELETE CASCADE,
    CONSTRAINT fk_comment_post FOREIGN KEY ("pid") REFERENCES "posts"("pid") ON DELETE CASCADE
);

DELETE FROM "comments";
DELETE FROM "posts";
DELETE FROM "users";

INSERT INTO "users" ("uid", "email", "password", "name", "avatar") VALUES
('user_1', 'alice@gmail.com', '$2a$12$k1RP1Bnl4jtrTn/MjR2fJuqc8Bb06gFXFoFuDwMi/qKm1v9u7uTFa', 'Alice', 'https://picsum.photos/200?seed=1'),
('user_2', 'bob@gmail.com', '$2a$12$jzRAgXQCX8HmAjg9CkgA9enDJ3zlKAvG5TegN3xtJDWTyLkWNOIk2', 'Bob', NULL),
('user_3', 'charlie@gmail.com', '$2a$12$JB/8fl/benZnlQOqMitfP.KQEvA6ase5rdLTNcK1sFdjT8S8UcbJC', 'Charlie', 'https://picsum.photos/200?seed=3'),
('user_4', 'david@gmail.com', '$2a$12$o3Yn456.VcsCnjaQd3H8cufpqjQUdEHpVAMr88ED/H8AEoeLjui4u', 'David', NULL);

INSERT INTO "posts" ("pid", "title", "content", "uid") VALUES
('post_1', 'First Day on Campus', 'This campus looks amazing!', 'user_1'),
('post_2', 'Database Tips', 'Always use Foreign Keys for integrity.', 'user_1'),
('post_3', 'AI is the future', 'AI is the future', 'user_4');

INSERT INTO "comments" ("cid", "content", "uid", "pid") VALUES
('comment_1', 'Welcome to the club!', 'user_2', 'post_1'),
('comment_2', 'Totally agree on the FKs.', 'user_3', 'post_2'),
('comment_3', 'I agree', 'user_1', 'post_3');