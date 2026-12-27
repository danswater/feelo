-- Local demo content: 6 users, 18 photo posts, follows, likes, comments,
-- hashtags. Generated; loaded by init.sh after the admin login exists.
-- Images live in docker/seed/media, mounted at services/public/seed.
-- Every seeded user's password is 'password'.

SET @secret = (SELECT value FROM engine4_core_settings WHERE name = 'core.secret');
SET @salt = '1234567';

-- Profile photos: a main file plus the thumb.profile child the API reads.
INSERT INTO engine4_storage_files
  (file_id, parent_file_id, type, parent_type, parent_id, user_id, creation_date, modified_date, storage_path, extension, name, mime_major, mime_minor, size, hash)
VALUES
  (1, NULL, NULL, 'user', 1, 1, NOW(), NOW(), 'public/seed/avatars/avatar-1.jpg', 'jpg', 'avatar-1.jpg', 'image', 'jpeg', 0, ''),
  (11, 1, 'thumb.profile', 'user', 1, 1, NOW(), NOW(), 'public/seed/avatars/avatar-1.jpg', 'jpg', 'avatar-1.jpg', 'image', 'jpeg', 0, ''),
  (2, NULL, NULL, 'user', 2, 2, NOW(), NOW(), 'public/seed/avatars/avatar-2.jpg', 'jpg', 'avatar-2.jpg', 'image', 'jpeg', 0, ''),
  (12, 2, 'thumb.profile', 'user', 2, 2, NOW(), NOW(), 'public/seed/avatars/avatar-2.jpg', 'jpg', 'avatar-2.jpg', 'image', 'jpeg', 0, ''),
  (3, NULL, NULL, 'user', 3, 3, NOW(), NOW(), 'public/seed/avatars/avatar-3.jpg', 'jpg', 'avatar-3.jpg', 'image', 'jpeg', 0, ''),
  (13, 3, 'thumb.profile', 'user', 3, 3, NOW(), NOW(), 'public/seed/avatars/avatar-3.jpg', 'jpg', 'avatar-3.jpg', 'image', 'jpeg', 0, ''),
  (4, NULL, NULL, 'user', 4, 4, NOW(), NOW(), 'public/seed/avatars/avatar-4.jpg', 'jpg', 'avatar-4.jpg', 'image', 'jpeg', 0, ''),
  (14, 4, 'thumb.profile', 'user', 4, 4, NOW(), NOW(), 'public/seed/avatars/avatar-4.jpg', 'jpg', 'avatar-4.jpg', 'image', 'jpeg', 0, ''),
  (5, NULL, NULL, 'user', 5, 5, NOW(), NOW(), 'public/seed/avatars/avatar-5.jpg', 'jpg', 'avatar-5.jpg', 'image', 'jpeg', 0, ''),
  (15, 5, 'thumb.profile', 'user', 5, 5, NOW(), NOW(), 'public/seed/avatars/avatar-5.jpg', 'jpg', 'avatar-5.jpg', 'image', 'jpeg', 0, ''),
  (6, NULL, NULL, 'user', 6, 6, NOW(), NOW(), 'public/seed/avatars/avatar-6.jpg', 'jpg', 'avatar-6.jpg', 'image', 'jpeg', 0, ''),
  (16, 6, 'thumb.profile', 'user', 6, 6, NOW(), NOW(), 'public/seed/avatars/avatar-6.jpg', 'jpg', 'avatar-6.jpg', 'image', 'jpeg', 0, ''),
  (7, NULL, NULL, 'user', 7, 7, NOW(), NOW(), 'public/seed/avatars/avatar-7.jpg', 'jpg', 'avatar-7.jpg', 'image', 'jpeg', 0, ''),
  (17, 7, 'thumb.profile', 'user', 7, 7, NOW(), NOW(), 'public/seed/avatars/avatar-7.jpg', 'jpg', 'avatar-7.jpg', 'image', 'jpeg', 0, '');

INSERT INTO engine4_users
  (user_id, email, username, displayname, password, salt, photo_id, level_id, enabled, verified, approved, creation_date, creation_ip, modified_date)
VALUES
  (2, 'maya@example.com', 'maya', 'Maya Reyes', MD5(CONCAT(@secret, 'password', @salt)), @salt, 2, 4, 1, 1, 1, NOW() - INTERVAL 30 DAY, 0, NOW()),
  (3, 'leo@example.com', 'leo', 'Leo Cruz', MD5(CONCAT(@secret, 'password', @salt)), @salt, 3, 4, 1, 1, 1, NOW() - INTERVAL 30 DAY, 0, NOW()),
  (4, 'aiko@example.com', 'aiko', 'Aiko Tanaka', MD5(CONCAT(@secret, 'password', @salt)), @salt, 4, 4, 1, 1, 1, NOW() - INTERVAL 30 DAY, 0, NOW()),
  (5, 'sam@example.com', 'sam', 'Sam Okafor', MD5(CONCAT(@secret, 'password', @salt)), @salt, 5, 4, 1, 1, 1, NOW() - INTERVAL 30 DAY, 0, NOW()),
  (6, 'nina@example.com', 'nina', 'Nina Petrova', MD5(CONCAT(@secret, 'password', @salt)), @salt, 6, 4, 1, 1, 1, NOW() - INTERVAL 30 DAY, 0, NOW()),
  (7, 'omar@example.com', 'omar', 'Omar Haddad', MD5(CONCAT(@secret, 'password', @salt)), @salt, 7, 4, 1, 1, 1, NOW() - INTERVAL 30 DAY, 0, NOW());
UPDATE engine4_users SET photo_id = 1 WHERE user_id = 1;

-- Posts. Each has one media row (cover_file_id) and one 'original' image file.
INSERT INTO engine4_whmedia_projects
  (project_id, user_id, category_id, title, description, creation_date, project_views, owner_type, search, cover_file_id, is_published)
VALUES
  (1, 2, 1, 'Sunset', 'Last light over the bay tonight.', NOW() - INTERVAL 1 DAY, 49, 'user', 1, NULL, 1),
  (2, 3, 1, 'Night City', 'Downtown after the rain.', NOW() - INTERVAL 2 DAY, 86, 'user', 1, NULL, 1),
  (3, 4, 1, 'Coastline', 'Walked the whole cliff path today.', NOW() - INTERVAL 3 DAY, 123, 'user', 1, NULL, 1),
  (4, 5, 1, 'Golden Hour', 'Ten minutes of perfect light.', NOW() - INTERVAL 4 DAY, 160, 'user', 1, NULL, 1),
  (5, 6, 1, 'Street Art', 'New mural on 5th street.', NOW() - INTERVAL 5 DAY, 197, 'user', 1, NULL, 1),
  (6, 7, 1, 'Blue Lagoon', 'Water this blue should be illegal.', NOW() - INTERVAL 6 DAY, 234, 'user', 1, NULL, 1),
  (7, 2, 1, 'Neon', 'Signs from the night market.', NOW() - INTERVAL 7 DAY, 21, 'user', 1, NULL, 1),
  (8, 3, 1, 'Forest Walk', 'Morning trail, no one else around.', NOW() - INTERVAL 8 DAY, 58, 'user', 1, NULL, 1),
  (9, 4, 1, 'Cafe', 'Best flat white in town.', NOW() - INTERVAL 9 DAY, 95, 'user', 1, NULL, 1),
  (10, 5, 1, 'Vinyl', 'Found this gem at the record fair.', NOW() - INTERVAL 10 DAY, 132, 'user', 1, NULL, 1),
  (11, 6, 1, 'Market', 'Saturday produce haul.', NOW() - INTERVAL 11 DAY, 169, 'user', 1, NULL, 1),
  (12, 7, 1, 'Skyline', 'View from the 40th floor.', NOW() - INTERVAL 12 DAY, 206, 'user', 1, NULL, 1),
  (13, 2, 1, 'Garden', 'The tomatoes finally came in.', NOW() - INTERVAL 13 DAY, 243, 'user', 1, NULL, 1),
  (14, 3, 1, 'Bloom', 'Spring is early this year.', NOW() - INTERVAL 14 DAY, 30, 'user', 1, NULL, 1),
  (15, 4, 1, 'Festival', 'Lights, music, everyone.', NOW() - INTERVAL 15 DAY, 67, 'user', 1, NULL, 1),
  (16, 5, 1, 'Hike', 'Summit before sunrise.', NOW() - INTERVAL 16 DAY, 104, 'user', 1, NULL, 1),
  (17, 6, 1, 'Road Trip', 'Day three, still no plan.', NOW() - INTERVAL 17 DAY, 141, 'user', 1, NULL, 1),
  (18, 7, 1, 'Lake', 'Still water, still mind.', NOW() - INTERVAL 18 DAY, 178, 'user', 1, NULL, 1);
INSERT INTO engine4_whmedia_medias (media_id, title, description, project_id, code, `order`, creation_date, is_url)
VALUES
  (1, 'Sunset', '', 1, NULL, 0, NOW() - INTERVAL 1 DAY, ''),
  (2, 'Night City', '', 2, NULL, 0, NOW() - INTERVAL 2 DAY, ''),
  (3, 'Coastline', '', 3, NULL, 0, NOW() - INTERVAL 3 DAY, ''),
  (4, 'Golden Hour', '', 4, NULL, 0, NOW() - INTERVAL 4 DAY, ''),
  (5, 'Street Art', '', 5, NULL, 0, NOW() - INTERVAL 5 DAY, ''),
  (6, 'Blue Lagoon', '', 6, NULL, 0, NOW() - INTERVAL 6 DAY, ''),
  (7, 'Neon', '', 7, NULL, 0, NOW() - INTERVAL 7 DAY, ''),
  (8, 'Forest Walk', '', 8, NULL, 0, NOW() - INTERVAL 8 DAY, ''),
  (9, 'Cafe', '', 9, NULL, 0, NOW() - INTERVAL 9 DAY, ''),
  (10, 'Vinyl', '', 10, NULL, 0, NOW() - INTERVAL 10 DAY, ''),
  (11, 'Market', '', 11, NULL, 0, NOW() - INTERVAL 11 DAY, ''),
  (12, 'Skyline', '', 12, NULL, 0, NOW() - INTERVAL 12 DAY, ''),
  (13, 'Garden', '', 13, NULL, 0, NOW() - INTERVAL 13 DAY, ''),
  (14, 'Bloom', '', 14, NULL, 0, NOW() - INTERVAL 14 DAY, ''),
  (15, 'Festival', '', 15, NULL, 0, NOW() - INTERVAL 15 DAY, ''),
  (16, 'Hike', '', 16, NULL, 0, NOW() - INTERVAL 16 DAY, ''),
  (17, 'Road Trip', '', 17, NULL, 0, NOW() - INTERVAL 17 DAY, ''),
  (18, 'Lake', '', 18, NULL, 0, NOW() - INTERVAL 18 DAY, '');
UPDATE engine4_whmedia_projects SET cover_file_id = project_id WHERE project_id BETWEEN 1 AND 18;
INSERT INTO engine4_storage_files
  (file_id, parent_file_id, type, parent_type, parent_id, user_id, creation_date, modified_date, storage_path, extension, name, mime_major, mime_minor, size, hash)
VALUES
  (101, NULL, 'original', 'whmedia_media', 1, 2, NOW() - INTERVAL 1 DAY, NOW() - INTERVAL 1 DAY, 'public/seed/posts/post-01.jpg', 'jpg', 'post-01.jpg', 'image', 'jpeg', 0, ''),
  (102, NULL, 'original', 'whmedia_media', 2, 3, NOW() - INTERVAL 2 DAY, NOW() - INTERVAL 2 DAY, 'public/seed/posts/post-02.jpg', 'jpg', 'post-02.jpg', 'image', 'jpeg', 0, ''),
  (103, NULL, 'original', 'whmedia_media', 3, 4, NOW() - INTERVAL 3 DAY, NOW() - INTERVAL 3 DAY, 'public/seed/posts/post-03.jpg', 'jpg', 'post-03.jpg', 'image', 'jpeg', 0, ''),
  (104, NULL, 'original', 'whmedia_media', 4, 5, NOW() - INTERVAL 4 DAY, NOW() - INTERVAL 4 DAY, 'public/seed/posts/post-04.jpg', 'jpg', 'post-04.jpg', 'image', 'jpeg', 0, ''),
  (105, NULL, 'original', 'whmedia_media', 5, 6, NOW() - INTERVAL 5 DAY, NOW() - INTERVAL 5 DAY, 'public/seed/posts/post-05.jpg', 'jpg', 'post-05.jpg', 'image', 'jpeg', 0, ''),
  (106, NULL, 'original', 'whmedia_media', 6, 7, NOW() - INTERVAL 6 DAY, NOW() - INTERVAL 6 DAY, 'public/seed/posts/post-06.jpg', 'jpg', 'post-06.jpg', 'image', 'jpeg', 0, ''),
  (107, NULL, 'original', 'whmedia_media', 7, 2, NOW() - INTERVAL 7 DAY, NOW() - INTERVAL 7 DAY, 'public/seed/posts/post-07.jpg', 'jpg', 'post-07.jpg', 'image', 'jpeg', 0, ''),
  (108, NULL, 'original', 'whmedia_media', 8, 3, NOW() - INTERVAL 8 DAY, NOW() - INTERVAL 8 DAY, 'public/seed/posts/post-08.jpg', 'jpg', 'post-08.jpg', 'image', 'jpeg', 0, ''),
  (109, NULL, 'original', 'whmedia_media', 9, 4, NOW() - INTERVAL 9 DAY, NOW() - INTERVAL 9 DAY, 'public/seed/posts/post-09.jpg', 'jpg', 'post-09.jpg', 'image', 'jpeg', 0, ''),
  (110, NULL, 'original', 'whmedia_media', 10, 5, NOW() - INTERVAL 10 DAY, NOW() - INTERVAL 10 DAY, 'public/seed/posts/post-10.jpg', 'jpg', 'post-10.jpg', 'image', 'jpeg', 0, ''),
  (111, NULL, 'original', 'whmedia_media', 11, 6, NOW() - INTERVAL 11 DAY, NOW() - INTERVAL 11 DAY, 'public/seed/posts/post-11.jpg', 'jpg', 'post-11.jpg', 'image', 'jpeg', 0, ''),
  (112, NULL, 'original', 'whmedia_media', 12, 7, NOW() - INTERVAL 12 DAY, NOW() - INTERVAL 12 DAY, 'public/seed/posts/post-12.jpg', 'jpg', 'post-12.jpg', 'image', 'jpeg', 0, ''),
  (113, NULL, 'original', 'whmedia_media', 13, 2, NOW() - INTERVAL 13 DAY, NOW() - INTERVAL 13 DAY, 'public/seed/posts/post-13.jpg', 'jpg', 'post-13.jpg', 'image', 'jpeg', 0, ''),
  (114, NULL, 'original', 'whmedia_media', 14, 3, NOW() - INTERVAL 14 DAY, NOW() - INTERVAL 14 DAY, 'public/seed/posts/post-14.jpg', 'jpg', 'post-14.jpg', 'image', 'jpeg', 0, ''),
  (115, NULL, 'original', 'whmedia_media', 15, 4, NOW() - INTERVAL 15 DAY, NOW() - INTERVAL 15 DAY, 'public/seed/posts/post-15.jpg', 'jpg', 'post-15.jpg', 'image', 'jpeg', 0, ''),
  (116, NULL, 'original', 'whmedia_media', 16, 5, NOW() - INTERVAL 16 DAY, NOW() - INTERVAL 16 DAY, 'public/seed/posts/post-16.jpg', 'jpg', 'post-16.jpg', 'image', 'jpeg', 0, ''),
  (117, NULL, 'original', 'whmedia_media', 17, 6, NOW() - INTERVAL 17 DAY, NOW() - INTERVAL 17 DAY, 'public/seed/posts/post-17.jpg', 'jpg', 'post-17.jpg', 'image', 'jpeg', 0, ''),
  (118, NULL, 'original', 'whmedia_media', 18, 7, NOW() - INTERVAL 18 DAY, NOW() - INTERVAL 18 DAY, 'public/seed/posts/post-18.jpg', 'jpg', 'post-18.jpg', 'image', 'jpeg', 0, '');
INSERT INTO engine4_whmedia_stream (user_id, project_id, creation_date)
VALUES
  (2, 1, NOW() - INTERVAL 1 DAY),
  (3, 2, NOW() - INTERVAL 2 DAY),
  (4, 3, NOW() - INTERVAL 3 DAY),
  (5, 4, NOW() - INTERVAL 4 DAY),
  (6, 5, NOW() - INTERVAL 5 DAY),
  (7, 6, NOW() - INTERVAL 6 DAY),
  (2, 7, NOW() - INTERVAL 7 DAY),
  (3, 8, NOW() - INTERVAL 8 DAY),
  (4, 9, NOW() - INTERVAL 9 DAY),
  (5, 10, NOW() - INTERVAL 10 DAY),
  (6, 11, NOW() - INTERVAL 11 DAY),
  (7, 12, NOW() - INTERVAL 12 DAY),
  (2, 13, NOW() - INTERVAL 13 DAY),
  (3, 14, NOW() - INTERVAL 14 DAY),
  (4, 15, NOW() - INTERVAL 15 DAY),
  (5, 16, NOW() - INTERVAL 16 DAY),
  (6, 17, NOW() - INTERVAL 17 DAY),
  (7, 18, NOW() - INTERVAL 18 DAY);

INSERT INTO engine4_whmedia_follow (user_id, follower_id, creation_date)
VALUES
  (2, 1, NOW() - INTERVAL 20 DAY),
  (3, 1, NOW() - INTERVAL 20 DAY),
  (4, 1, NOW() - INTERVAL 20 DAY),
  (5, 1, NOW() - INTERVAL 20 DAY),
  (6, 1, NOW() - INTERVAL 20 DAY),
  (7, 1, NOW() - INTERVAL 20 DAY),
  (3, 2, NOW() - INTERVAL 20 DAY),
  (4, 2, NOW() - INTERVAL 20 DAY),
  (2, 3, NOW() - INTERVAL 20 DAY),
  (5, 3, NOW() - INTERVAL 20 DAY),
  (2, 4, NOW() - INTERVAL 20 DAY),
  (6, 4, NOW() - INTERVAL 20 DAY),
  (7, 5, NOW() - INTERVAL 20 DAY),
  (2, 6, NOW() - INTERVAL 20 DAY),
  (7, 6, NOW() - INTERVAL 20 DAY),
  (3, 7, NOW() - INTERVAL 20 DAY),
  (1, 2, NOW() - INTERVAL 20 DAY),
  (1, 3, NOW() - INTERVAL 20 DAY);

INSERT INTO engine4_core_likes (resource_type, resource_id, poster_type, poster_id)
VALUES
  ('whmedia_project', 1, 'user', 1),
  ('whmedia_project', 1, 'user', 3),
  ('whmedia_project', 1, 'user', 4),
  ('whmedia_project', 1, 'user', 5),
  ('whmedia_project', 2, 'user', 1),
  ('whmedia_project', 2, 'user', 2),
  ('whmedia_project', 2, 'user', 6),
  ('whmedia_project', 3, 'user', 2),
  ('whmedia_project', 3, 'user', 5),
  ('whmedia_project', 4, 'user', 1),
  ('whmedia_project', 4, 'user', 2),
  ('whmedia_project', 4, 'user', 3),
  ('whmedia_project', 4, 'user', 6),
  ('whmedia_project', 4, 'user', 7),
  ('whmedia_project', 5, 'user', 2),
  ('whmedia_project', 5, 'user', 7),
  ('whmedia_project', 6, 'user', 1),
  ('whmedia_project', 6, 'user', 4),
  ('whmedia_project', 7, 'user', 3),
  ('whmedia_project', 8, 'user', 2),
  ('whmedia_project', 8, 'user', 4),
  ('whmedia_project', 8, 'user', 6),
  ('whmedia_project', 9, 'user', 1),
  ('whmedia_project', 9, 'user', 5),
  ('whmedia_project', 9, 'user', 6),
  ('whmedia_project', 10, 'user', 7),
  ('whmedia_project', 11, 'user', 2),
  ('whmedia_project', 11, 'user', 3),
  ('whmedia_project', 12, 'user', 1),
  ('whmedia_project', 12, 'user', 4),
  ('whmedia_project', 12, 'user', 5),
  ('whmedia_project', 13, 'user', 3),
  ('whmedia_project', 13, 'user', 6),
  ('whmedia_project', 14, 'user', 2),
  ('whmedia_project', 15, 'user', 1),
  ('whmedia_project', 15, 'user', 3),
  ('whmedia_project', 15, 'user', 5),
  ('whmedia_project', 15, 'user', 7),
  ('whmedia_project', 16, 'user', 4),
  ('whmedia_project', 17, 'user', 2),
  ('whmedia_project', 17, 'user', 5),
  ('whmedia_project', 18, 'user', 1);

INSERT INTO engine4_whcomments_comments (parent_id, resource_type, resource_id, poster_type, poster_id, body, creation_date, like_count, lt, rt, deleted)
VALUES
  (NULL, 'whmedia_project', 1, 'user', 3, 'Wow, those colors!', NOW() - INTERVAL 1 DAY + INTERVAL 1 HOUR, 0, 1, 2, 0),
  (NULL, 'whmedia_project', 1, 'user', 4, 'Where is this?', NOW() - INTERVAL 1 DAY + INTERVAL 2 HOUR, 0, 3, 4, 0),
  (NULL, 'whmedia_project', 1, 'user', 2, 'Pier 7, around 6pm.', NOW() - INTERVAL 1 DAY + INTERVAL 3 HOUR, 0, 5, 6, 0),
  (NULL, 'whmedia_project', 2, 'user', 2, 'Love the reflections.', NOW() - INTERVAL 2 DAY + INTERVAL 1 HOUR, 0, 1, 2, 0),
  (NULL, 'whmedia_project', 4, 'user', 6, 'Perfect timing.', NOW() - INTERVAL 4 DAY + INTERVAL 1 HOUR, 0, 1, 2, 0),
  (NULL, 'whmedia_project', 4, 'user', 7, 'Wallpaper material.', NOW() - INTERVAL 4 DAY + INTERVAL 2 HOUR, 0, 3, 4, 0),
  (NULL, 'whmedia_project', 5, 'user', 7, 'Who''s the artist?', NOW() - INTERVAL 5 DAY + INTERVAL 1 HOUR, 0, 1, 2, 0),
  (NULL, 'whmedia_project', 9, 'user', 1, 'Adding this to my list.', NOW() - INTERVAL 9 DAY + INTERVAL 1 HOUR, 0, 1, 2, 0),
  (NULL, 'whmedia_project', 9, 'user', 5, 'Their croissants too!', NOW() - INTERVAL 9 DAY + INTERVAL 2 HOUR, 0, 3, 4, 0),
  (NULL, 'whmedia_project', 12, 'user', 3, 'Vertigo just looking at it.', NOW() - INTERVAL 12 DAY + INTERVAL 1 HOUR, 0, 1, 2, 0),
  (NULL, 'whmedia_project', 15, 'user', 2, 'Was there too!', NOW() - INTERVAL 15 DAY + INTERVAL 1 HOUR, 0, 1, 2, 0),
  (NULL, 'whmedia_project', 15, 'user', 6, 'Best night of the summer.', NOW() - INTERVAL 15 DAY + INTERVAL 2 HOUR, 0, 3, 4, 0);
UPDATE engine4_whmedia_projects SET comment_count = 3 WHERE project_id = 1;
UPDATE engine4_whmedia_projects SET comment_count = 1 WHERE project_id = 2;
UPDATE engine4_whmedia_projects SET comment_count = 2 WHERE project_id = 4;
UPDATE engine4_whmedia_projects SET comment_count = 1 WHERE project_id = 5;
UPDATE engine4_whmedia_projects SET comment_count = 2 WHERE project_id = 9;
UPDATE engine4_whmedia_projects SET comment_count = 1 WHERE project_id = 12;
UPDATE engine4_whmedia_projects SET comment_count = 2 WHERE project_id = 15;

INSERT IGNORE INTO engine4_core_tags (text)
VALUES ('art'), ('city'), ('coffee'), ('food'), ('hiking'), ('music'), ('nature'), ('night'), ('photography'), ('sunset'), ('travel');
INSERT INTO engine4_core_tagmaps (resource_type, resource_id, tagger_type, tagger_id, tag_type, tag_id, creation_date)
VALUES
  ('whmedia_project', 1, 'user', 2, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'sunset'), NOW() - INTERVAL 1 DAY),
  ('whmedia_project', 1, 'user', 2, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'travel'), NOW() - INTERVAL 1 DAY),
  ('whmedia_project', 2, 'user', 3, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'city'), NOW() - INTERVAL 2 DAY),
  ('whmedia_project', 2, 'user', 3, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'night'), NOW() - INTERVAL 2 DAY),
  ('whmedia_project', 3, 'user', 4, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'travel'), NOW() - INTERVAL 3 DAY),
  ('whmedia_project', 3, 'user', 4, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'nature'), NOW() - INTERVAL 3 DAY),
  ('whmedia_project', 4, 'user', 5, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'sunset'), NOW() - INTERVAL 4 DAY),
  ('whmedia_project', 4, 'user', 5, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'photography'), NOW() - INTERVAL 4 DAY),
  ('whmedia_project', 5, 'user', 6, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'art'), NOW() - INTERVAL 5 DAY),
  ('whmedia_project', 5, 'user', 6, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'city'), NOW() - INTERVAL 5 DAY),
  ('whmedia_project', 6, 'user', 7, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'travel'), NOW() - INTERVAL 6 DAY),
  ('whmedia_project', 6, 'user', 7, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'nature'), NOW() - INTERVAL 6 DAY),
  ('whmedia_project', 7, 'user', 2, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'night'), NOW() - INTERVAL 7 DAY),
  ('whmedia_project', 7, 'user', 2, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'city'), NOW() - INTERVAL 7 DAY),
  ('whmedia_project', 8, 'user', 3, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'nature'), NOW() - INTERVAL 8 DAY),
  ('whmedia_project', 8, 'user', 3, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'hiking'), NOW() - INTERVAL 8 DAY),
  ('whmedia_project', 9, 'user', 4, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'food'), NOW() - INTERVAL 9 DAY),
  ('whmedia_project', 9, 'user', 4, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'coffee'), NOW() - INTERVAL 9 DAY),
  ('whmedia_project', 10, 'user', 5, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'music'), NOW() - INTERVAL 10 DAY),
  ('whmedia_project', 11, 'user', 6, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'food'), NOW() - INTERVAL 11 DAY),
  ('whmedia_project', 12, 'user', 7, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'city'), NOW() - INTERVAL 12 DAY),
  ('whmedia_project', 12, 'user', 7, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'photography'), NOW() - INTERVAL 12 DAY),
  ('whmedia_project', 13, 'user', 2, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'nature'), NOW() - INTERVAL 13 DAY),
  ('whmedia_project', 14, 'user', 3, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'nature'), NOW() - INTERVAL 14 DAY),
  ('whmedia_project', 14, 'user', 3, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'photography'), NOW() - INTERVAL 14 DAY),
  ('whmedia_project', 15, 'user', 4, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'music'), NOW() - INTERVAL 15 DAY),
  ('whmedia_project', 15, 'user', 4, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'night'), NOW() - INTERVAL 15 DAY),
  ('whmedia_project', 16, 'user', 5, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'hiking'), NOW() - INTERVAL 16 DAY),
  ('whmedia_project', 16, 'user', 5, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'travel'), NOW() - INTERVAL 16 DAY),
  ('whmedia_project', 17, 'user', 6, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'travel'), NOW() - INTERVAL 17 DAY),
  ('whmedia_project', 18, 'user', 7, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'nature'), NOW() - INTERVAL 18 DAY);
INSERT INTO engine4_whmedia_followhashtag (hashtag_id, follower_id)
VALUES
  ((SELECT tag_id FROM engine4_core_tags WHERE text = 'travel'), 1),
  ((SELECT tag_id FROM engine4_core_tags WHERE text = 'music'), 1),
  ((SELECT tag_id FROM engine4_core_tags WHERE text = 'nature'), 2),
  ((SELECT tag_id FROM engine4_core_tags WHERE text = 'food'), 4);
