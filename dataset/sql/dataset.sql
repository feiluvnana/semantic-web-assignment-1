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