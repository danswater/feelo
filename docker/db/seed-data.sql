-- Local demo content: 6 users, 18 photo posts, follows, likes, comments,
-- hashtags. Generated; loaded by init.sh after the admin login exists.
-- Images live in docker/seed/media, copied to services/public/seed at web start.
-- Every seeded user's password is 'password'.

SET @secret = (SELECT value FROM engine4_core_settings WHERE name = 'core.secret');
SET @salt = '1234567';

-- Profile photos: a main file plus the thumb.profile child the API reads.
INSERT INTO engine4_storage_files
  (file_id, parent_file_id, type, parent_type, parent_id, user_id, creation_date, modified_date, storage_path, extension, name, mime_major, mime_minor, size, hash)
VALUES
  (1, NULL, NULL, 'user', 1, 1, NOW(), NOW(), 'public/seed/avatars/avatar-1.jpg', 'jpg', 'avatar-1.jpg', 'image', 'jpeg', 0, ''),
  (11, 1, 'thumb.profile', 'user', 1, 1, NOW(), NOW(), 'public/seed/avatars/avatar-1.jpg', 'jpg', 'avatar-1.jpg', 'image', 'jpeg', 0, ''),
  (3, NULL, NULL, 'user', 3, 3, NOW(), NOW(), 'public/seed/avatars/avatar-2.jpg', 'jpg', 'avatar-2.jpg', 'image', 'jpeg', 0, ''),
  (13, 3, 'thumb.profile', 'user', 3, 3, NOW(), NOW(), 'public/seed/avatars/avatar-2.jpg', 'jpg', 'avatar-2.jpg', 'image', 'jpeg', 0, ''),
  (4, NULL, NULL, 'user', 4, 4, NOW(), NOW(), 'public/seed/avatars/avatar-3.jpg', 'jpg', 'avatar-3.jpg', 'image', 'jpeg', 0, ''),
  (14, 4, 'thumb.profile', 'user', 4, 4, NOW(), NOW(), 'public/seed/avatars/avatar-3.jpg', 'jpg', 'avatar-3.jpg', 'image', 'jpeg', 0, ''),
  (5, NULL, NULL, 'user', 5, 5, NOW(), NOW(), 'public/seed/avatars/avatar-4.jpg', 'jpg', 'avatar-4.jpg', 'image', 'jpeg', 0, ''),
  (15, 5, 'thumb.profile', 'user', 5, 5, NOW(), NOW(), 'public/seed/avatars/avatar-4.jpg', 'jpg', 'avatar-4.jpg', 'image', 'jpeg', 0, ''),
  (6, NULL, NULL, 'user', 6, 6, NOW(), NOW(), 'public/seed/avatars/avatar-5.jpg', 'jpg', 'avatar-5.jpg', 'image', 'jpeg', 0, ''),
  (16, 6, 'thumb.profile', 'user', 6, 6, NOW(), NOW(), 'public/seed/avatars/avatar-5.jpg', 'jpg', 'avatar-5.jpg', 'image', 'jpeg', 0, ''),
  (7, NULL, NULL, 'user', 7, 7, NOW(), NOW(), 'public/seed/avatars/avatar-6.jpg', 'jpg', 'avatar-6.jpg', 'image', 'jpeg', 0, ''),
  (17, 7, 'thumb.profile', 'user', 7, 7, NOW(), NOW(), 'public/seed/avatars/avatar-6.jpg', 'jpg', 'avatar-6.jpg', 'image', 'jpeg', 0, ''),
  (8, NULL, NULL, 'user', 8, 8, NOW(), NOW(), 'public/seed/avatars/avatar-7.jpg', 'jpg', 'avatar-7.jpg', 'image', 'jpeg', 0, ''),
  (18, 8, 'thumb.profile', 'user', 8, 8, NOW(), NOW(), 'public/seed/avatars/avatar-7.jpg', 'jpg', 'avatar-7.jpg', 'image', 'jpeg', 0, '');

INSERT INTO engine4_users
  (user_id, email, username, displayname, password, salt, photo_id, level_id, enabled, verified, approved, creation_date, creation_ip, modified_date)
VALUES
  (3, 'maya@example.com', 'maya', 'Maya Reyes', MD5(CONCAT(@secret, 'password', @salt)), @salt, 3, 4, 1, 1, 1, NOW() - INTERVAL 30 DAY, 0, NOW()),
  (4, 'leo@example.com', 'leo', 'Leo Cruz', MD5(CONCAT(@secret, 'password', @salt)), @salt, 4, 4, 1, 1, 1, NOW() - INTERVAL 30 DAY, 0, NOW()),
  (5, 'aiko@example.com', 'aiko', 'Aiko Tanaka', MD5(CONCAT(@secret, 'password', @salt)), @salt, 5, 4, 1, 1, 1, NOW() - INTERVAL 30 DAY, 0, NOW()),
  (6, 'sam@example.com', 'sam', 'Sam Okafor', MD5(CONCAT(@secret, 'password', @salt)), @salt, 6, 4, 1, 1, 1, NOW() - INTERVAL 30 DAY, 0, NOW()),
  (7, 'nina@example.com', 'nina', 'Nina Petrova', MD5(CONCAT(@secret, 'password', @salt)), @salt, 7, 4, 1, 1, 1, NOW() - INTERVAL 30 DAY, 0, NOW()),
  (8, 'omar@example.com', 'omar', 'Omar Haddad', MD5(CONCAT(@secret, 'password', @salt)), @salt, 8, 4, 1, 1, 1, NOW() - INTERVAL 30 DAY, 0, NOW());
UPDATE engine4_users SET photo_id = 1 WHERE user_id = 1;
INSERT INTO engine4_authorization_allow (resource_type, resource_id, action, role, value)
VALUES
  ('user', 3, 'view', 'member', 1),
  ('user', 3, 'view', 'network', 1),
  ('user', 3, 'view', 'registered', 1),
  ('user', 3, 'view', 'everyone', 1),
  ('user', 3, 'comment', 'member', 1),
  ('user', 3, 'comment', 'network', 1),
  ('user', 3, 'comment', 'registered', 1),
  ('user', 3, 'comment', 'everyone', 1),
  ('user', 4, 'view', 'member', 1),
  ('user', 4, 'view', 'network', 1),
  ('user', 4, 'view', 'registered', 1),
  ('user', 4, 'view', 'everyone', 1),
  ('user', 4, 'comment', 'member', 1),
  ('user', 4, 'comment', 'network', 1),
  ('user', 4, 'comment', 'registered', 1),
  ('user', 4, 'comment', 'everyone', 1),
  ('user', 5, 'view', 'member', 1),
  ('user', 5, 'view', 'network', 1),
  ('user', 5, 'view', 'registered', 1),
  ('user', 5, 'view', 'everyone', 1),
  ('user', 5, 'comment', 'member', 1),
  ('user', 5, 'comment', 'network', 1),
  ('user', 5, 'comment', 'registered', 1),
  ('user', 5, 'comment', 'everyone', 1),
  ('user', 6, 'view', 'member', 1),
  ('user', 6, 'view', 'network', 1),
  ('user', 6, 'view', 'registered', 1),
  ('user', 6, 'view', 'everyone', 1),
  ('user', 6, 'comment', 'member', 1),
  ('user', 6, 'comment', 'network', 1),
  ('user', 6, 'comment', 'registered', 1),
  ('user', 6, 'comment', 'everyone', 1),
  ('user', 7, 'view', 'member', 1),
  ('user', 7, 'view', 'network', 1),
  ('user', 7, 'view', 'registered', 1),
  ('user', 7, 'view', 'everyone', 1),
  ('user', 7, 'comment', 'member', 1),
  ('user', 7, 'comment', 'network', 1),
  ('user', 7, 'comment', 'registered', 1),
  ('user', 7, 'comment', 'everyone', 1),
  ('user', 8, 'view', 'member', 1),
  ('user', 8, 'view', 'network', 1),
  ('user', 8, 'view', 'registered', 1),
  ('user', 8, 'view', 'everyone', 1),
  ('user', 8, 'comment', 'member', 1),
  ('user', 8, 'comment', 'network', 1),
  ('user', 8, 'comment', 'registered', 1),
  ('user', 8, 'comment', 'everyone', 1);

-- Posts. Each has one media row (cover_file_id) and, as Whmedia_Api_Core creates
-- them, a main image file (type NULL) plus its 'original' child.
INSERT INTO engine4_whmedia_projects
  (project_id, user_id, category_id, title, description, creation_date, project_views, owner_type, search, cover_file_id, is_published)
VALUES
  (1, 3, 1, 'Sunset', 'Last light over the bay tonight.', NOW() - INTERVAL 1 DAY, 49, 'user', 1, NULL, 1),
  (2, 4, 1, 'Night City', 'Downtown after the rain.', NOW() - INTERVAL 2 DAY, 86, 'user', 1, NULL, 1),
  (3, 5, 1, 'Coastline', 'Walked the whole cliff path today.', NOW() - INTERVAL 3 DAY, 123, 'user', 1, NULL, 1),
  (4, 6, 1, 'Golden Hour', 'Ten minutes of perfect light.', NOW() - INTERVAL 4 DAY, 160, 'user', 1, NULL, 1),
  (5, 7, 1, 'Street Art', 'New mural on 5th street.', NOW() - INTERVAL 5 DAY, 197, 'user', 1, NULL, 1),
  (6, 8, 1, 'Blue Lagoon', 'Water this blue should be illegal.', NOW() - INTERVAL 6 DAY, 234, 'user', 1, NULL, 1),
  (7, 3, 1, 'Neon', 'Signs from the night market.', NOW() - INTERVAL 7 DAY, 21, 'user', 1, NULL, 1),
  (8, 4, 1, 'Forest Walk', 'Morning trail, no one else around.', NOW() - INTERVAL 8 DAY, 58, 'user', 1, NULL, 1),
  (9, 5, 1, 'Cafe', 'Best flat white in town.', NOW() - INTERVAL 9 DAY, 95, 'user', 1, NULL, 1),
  (10, 6, 1, 'Vinyl', 'Found this gem at the record fair.', NOW() - INTERVAL 10 DAY, 132, 'user', 1, NULL, 1),
  (11, 7, 1, 'Market', 'Saturday produce haul.', NOW() - INTERVAL 11 DAY, 169, 'user', 1, NULL, 1),
  (12, 8, 1, 'Skyline', 'View from the 40th floor.', NOW() - INTERVAL 12 DAY, 206, 'user', 1, NULL, 1),
  (13, 3, 1, 'Garden', 'The tomatoes finally came in.', NOW() - INTERVAL 13 DAY, 243, 'user', 1, NULL, 1),
  (14, 4, 1, 'Bloom', 'Spring is early this year.', NOW() - INTERVAL 14 DAY, 30, 'user', 1, NULL, 1),
  (15, 5, 1, 'Festival', 'Lights, music, everyone.', NOW() - INTERVAL 15 DAY, 67, 'user', 1, NULL, 1),
  (16, 6, 1, 'Hike', 'Summit before sunrise.', NOW() - INTERVAL 16 DAY, 104, 'user', 1, NULL, 1),
  (17, 7, 1, 'Road Trip', 'Day three, still no plan.', NOW() - INTERVAL 17 DAY, 141, 'user', 1, NULL, 1),
  (18, 8, 1, 'Lake', 'Still water, still mind.', NOW() - INTERVAL 18 DAY, 178, 'user', 1, NULL, 1);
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
  (101, NULL, NULL, 'whmedia_media', 1, 3, NOW() - INTERVAL 1 DAY, NOW() - INTERVAL 1 DAY, 'public/seed/posts/post-01.jpg', 'jpg', 'post-01.jpg', 'image', 'jpeg', 0, ''),
  (201, 101, 'original', 'whmedia_media', 1, 3, NOW() - INTERVAL 1 DAY, NOW() - INTERVAL 1 DAY, 'public/seed/posts/post-01.jpg', 'jpg', 'post-01.jpg', 'image', 'jpeg', 0, ''),
  (102, NULL, NULL, 'whmedia_media', 2, 4, NOW() - INTERVAL 2 DAY, NOW() - INTERVAL 2 DAY, 'public/seed/posts/post-02.jpg', 'jpg', 'post-02.jpg', 'image', 'jpeg', 0, ''),
  (202, 102, 'original', 'whmedia_media', 2, 4, NOW() - INTERVAL 2 DAY, NOW() - INTERVAL 2 DAY, 'public/seed/posts/post-02.jpg', 'jpg', 'post-02.jpg', 'image', 'jpeg', 0, ''),
  (103, NULL, NULL, 'whmedia_media', 3, 5, NOW() - INTERVAL 3 DAY, NOW() - INTERVAL 3 DAY, 'public/seed/posts/post-03.jpg', 'jpg', 'post-03.jpg', 'image', 'jpeg', 0, ''),
  (203, 103, 'original', 'whmedia_media', 3, 5, NOW() - INTERVAL 3 DAY, NOW() - INTERVAL 3 DAY, 'public/seed/posts/post-03.jpg', 'jpg', 'post-03.jpg', 'image', 'jpeg', 0, ''),
  (104, NULL, NULL, 'whmedia_media', 4, 6, NOW() - INTERVAL 4 DAY, NOW() - INTERVAL 4 DAY, 'public/seed/posts/post-04.jpg', 'jpg', 'post-04.jpg', 'image', 'jpeg', 0, ''),
  (204, 104, 'original', 'whmedia_media', 4, 6, NOW() - INTERVAL 4 DAY, NOW() - INTERVAL 4 DAY, 'public/seed/posts/post-04.jpg', 'jpg', 'post-04.jpg', 'image', 'jpeg', 0, ''),
  (105, NULL, NULL, 'whmedia_media', 5, 7, NOW() - INTERVAL 5 DAY, NOW() - INTERVAL 5 DAY, 'public/seed/posts/post-05.jpg', 'jpg', 'post-05.jpg', 'image', 'jpeg', 0, ''),
  (205, 105, 'original', 'whmedia_media', 5, 7, NOW() - INTERVAL 5 DAY, NOW() - INTERVAL 5 DAY, 'public/seed/posts/post-05.jpg', 'jpg', 'post-05.jpg', 'image', 'jpeg', 0, ''),
  (106, NULL, NULL, 'whmedia_media', 6, 8, NOW() - INTERVAL 6 DAY, NOW() - INTERVAL 6 DAY, 'public/seed/posts/post-06.jpg', 'jpg', 'post-06.jpg', 'image', 'jpeg', 0, ''),
  (206, 106, 'original', 'whmedia_media', 6, 8, NOW() - INTERVAL 6 DAY, NOW() - INTERVAL 6 DAY, 'public/seed/posts/post-06.jpg', 'jpg', 'post-06.jpg', 'image', 'jpeg', 0, ''),
  (107, NULL, NULL, 'whmedia_media', 7, 3, NOW() - INTERVAL 7 DAY, NOW() - INTERVAL 7 DAY, 'public/seed/posts/post-07.jpg', 'jpg', 'post-07.jpg', 'image', 'jpeg', 0, ''),
  (207, 107, 'original', 'whmedia_media', 7, 3, NOW() - INTERVAL 7 DAY, NOW() - INTERVAL 7 DAY, 'public/seed/posts/post-07.jpg', 'jpg', 'post-07.jpg', 'image', 'jpeg', 0, ''),
  (108, NULL, NULL, 'whmedia_media', 8, 4, NOW() - INTERVAL 8 DAY, NOW() - INTERVAL 8 DAY, 'public/seed/posts/post-08.jpg', 'jpg', 'post-08.jpg', 'image', 'jpeg', 0, ''),
  (208, 108, 'original', 'whmedia_media', 8, 4, NOW() - INTERVAL 8 DAY, NOW() - INTERVAL 8 DAY, 'public/seed/posts/post-08.jpg', 'jpg', 'post-08.jpg', 'image', 'jpeg', 0, ''),
  (109, NULL, NULL, 'whmedia_media', 9, 5, NOW() - INTERVAL 9 DAY, NOW() - INTERVAL 9 DAY, 'public/seed/posts/post-09.jpg', 'jpg', 'post-09.jpg', 'image', 'jpeg', 0, ''),
  (209, 109, 'original', 'whmedia_media', 9, 5, NOW() - INTERVAL 9 DAY, NOW() - INTERVAL 9 DAY, 'public/seed/posts/post-09.jpg', 'jpg', 'post-09.jpg', 'image', 'jpeg', 0, ''),
  (110, NULL, NULL, 'whmedia_media', 10, 6, NOW() - INTERVAL 10 DAY, NOW() - INTERVAL 10 DAY, 'public/seed/posts/post-10.jpg', 'jpg', 'post-10.jpg', 'image', 'jpeg', 0, ''),
  (210, 110, 'original', 'whmedia_media', 10, 6, NOW() - INTERVAL 10 DAY, NOW() - INTERVAL 10 DAY, 'public/seed/posts/post-10.jpg', 'jpg', 'post-10.jpg', 'image', 'jpeg', 0, ''),
  (111, NULL, NULL, 'whmedia_media', 11, 7, NOW() - INTERVAL 11 DAY, NOW() - INTERVAL 11 DAY, 'public/seed/posts/post-11.jpg', 'jpg', 'post-11.jpg', 'image', 'jpeg', 0, ''),
  (211, 111, 'original', 'whmedia_media', 11, 7, NOW() - INTERVAL 11 DAY, NOW() - INTERVAL 11 DAY, 'public/seed/posts/post-11.jpg', 'jpg', 'post-11.jpg', 'image', 'jpeg', 0, ''),
  (112, NULL, NULL, 'whmedia_media', 12, 8, NOW() - INTERVAL 12 DAY, NOW() - INTERVAL 12 DAY, 'public/seed/posts/post-12.jpg', 'jpg', 'post-12.jpg', 'image', 'jpeg', 0, ''),
  (212, 112, 'original', 'whmedia_media', 12, 8, NOW() - INTERVAL 12 DAY, NOW() - INTERVAL 12 DAY, 'public/seed/posts/post-12.jpg', 'jpg', 'post-12.jpg', 'image', 'jpeg', 0, ''),
  (113, NULL, NULL, 'whmedia_media', 13, 3, NOW() - INTERVAL 13 DAY, NOW() - INTERVAL 13 DAY, 'public/seed/posts/post-13.jpg', 'jpg', 'post-13.jpg', 'image', 'jpeg', 0, ''),
  (213, 113, 'original', 'whmedia_media', 13, 3, NOW() - INTERVAL 13 DAY, NOW() - INTERVAL 13 DAY, 'public/seed/posts/post-13.jpg', 'jpg', 'post-13.jpg', 'image', 'jpeg', 0, ''),
  (114, NULL, NULL, 'whmedia_media', 14, 4, NOW() - INTERVAL 14 DAY, NOW() - INTERVAL 14 DAY, 'public/seed/posts/post-14.jpg', 'jpg', 'post-14.jpg', 'image', 'jpeg', 0, ''),
  (214, 114, 'original', 'whmedia_media', 14, 4, NOW() - INTERVAL 14 DAY, NOW() - INTERVAL 14 DAY, 'public/seed/posts/post-14.jpg', 'jpg', 'post-14.jpg', 'image', 'jpeg', 0, ''),
  (115, NULL, NULL, 'whmedia_media', 15, 5, NOW() - INTERVAL 15 DAY, NOW() - INTERVAL 15 DAY, 'public/seed/posts/post-15.jpg', 'jpg', 'post-15.jpg', 'image', 'jpeg', 0, ''),
  (215, 115, 'original', 'whmedia_media', 15, 5, NOW() - INTERVAL 15 DAY, NOW() - INTERVAL 15 DAY, 'public/seed/posts/post-15.jpg', 'jpg', 'post-15.jpg', 'image', 'jpeg', 0, ''),
  (116, NULL, NULL, 'whmedia_media', 16, 6, NOW() - INTERVAL 16 DAY, NOW() - INTERVAL 16 DAY, 'public/seed/posts/post-16.jpg', 'jpg', 'post-16.jpg', 'image', 'jpeg', 0, ''),
  (216, 116, 'original', 'whmedia_media', 16, 6, NOW() - INTERVAL 16 DAY, NOW() - INTERVAL 16 DAY, 'public/seed/posts/post-16.jpg', 'jpg', 'post-16.jpg', 'image', 'jpeg', 0, ''),
  (117, NULL, NULL, 'whmedia_media', 17, 7, NOW() - INTERVAL 17 DAY, NOW() - INTERVAL 17 DAY, 'public/seed/posts/post-17.jpg', 'jpg', 'post-17.jpg', 'image', 'jpeg', 0, ''),
  (217, 117, 'original', 'whmedia_media', 17, 7, NOW() - INTERVAL 17 DAY, NOW() - INTERVAL 17 DAY, 'public/seed/posts/post-17.jpg', 'jpg', 'post-17.jpg', 'image', 'jpeg', 0, ''),
  (118, NULL, NULL, 'whmedia_media', 18, 8, NOW() - INTERVAL 18 DAY, NOW() - INTERVAL 18 DAY, 'public/seed/posts/post-18.jpg', 'jpg', 'post-18.jpg', 'image', 'jpeg', 0, ''),
  (218, 118, 'original', 'whmedia_media', 18, 8, NOW() - INTERVAL 18 DAY, NOW() - INTERVAL 18 DAY, 'public/seed/posts/post-18.jpg', 'jpg', 'post-18.jpg', 'image', 'jpeg', 0, '');
INSERT INTO engine4_whmedia_stream (user_id, project_id, creation_date)
VALUES
  (3, 1, NOW() - INTERVAL 1 DAY),
  (4, 2, NOW() - INTERVAL 2 DAY),
  (5, 3, NOW() - INTERVAL 3 DAY),
  (6, 4, NOW() - INTERVAL 4 DAY),
  (7, 5, NOW() - INTERVAL 5 DAY),
  (8, 6, NOW() - INTERVAL 6 DAY),
  (3, 7, NOW() - INTERVAL 7 DAY),
  (4, 8, NOW() - INTERVAL 8 DAY),
  (5, 9, NOW() - INTERVAL 9 DAY),
  (6, 10, NOW() - INTERVAL 10 DAY),
  (7, 11, NOW() - INTERVAL 11 DAY),
  (8, 12, NOW() - INTERVAL 12 DAY),
  (3, 13, NOW() - INTERVAL 13 DAY),
  (4, 14, NOW() - INTERVAL 14 DAY),
  (5, 15, NOW() - INTERVAL 15 DAY),
  (6, 16, NOW() - INTERVAL 16 DAY),
  (7, 17, NOW() - INTERVAL 17 DAY),
  (8, 18, NOW() - INTERVAL 18 DAY);

INSERT INTO engine4_whmedia_follow (user_id, follower_id, creation_date)
VALUES
  (3, 1, NOW() - INTERVAL 20 DAY),
  (4, 1, NOW() - INTERVAL 20 DAY),
  (5, 1, NOW() - INTERVAL 20 DAY),
  (6, 1, NOW() - INTERVAL 20 DAY),
  (7, 1, NOW() - INTERVAL 20 DAY),
  (8, 1, NOW() - INTERVAL 20 DAY),
  (4, 3, NOW() - INTERVAL 20 DAY),
  (5, 3, NOW() - INTERVAL 20 DAY),
  (3, 4, NOW() - INTERVAL 20 DAY),
  (6, 4, NOW() - INTERVAL 20 DAY),
  (3, 5, NOW() - INTERVAL 20 DAY),
  (7, 5, NOW() - INTERVAL 20 DAY),
  (8, 6, NOW() - INTERVAL 20 DAY),
  (3, 7, NOW() - INTERVAL 20 DAY),
  (8, 7, NOW() - INTERVAL 20 DAY),
  (4, 8, NOW() - INTERVAL 20 DAY),
  (1, 3, NOW() - INTERVAL 20 DAY),
  (1, 4, NOW() - INTERVAL 20 DAY);

INSERT INTO engine4_core_likes (resource_type, resource_id, poster_type, poster_id)
VALUES
  ('whmedia_project', 1, 'user', 1),
  ('whmedia_project', 1, 'user', 4),
  ('whmedia_project', 1, 'user', 5),
  ('whmedia_project', 1, 'user', 6),
  ('whmedia_project', 2, 'user', 1),
  ('whmedia_project', 2, 'user', 3),
  ('whmedia_project', 2, 'user', 7),
  ('whmedia_project', 3, 'user', 3),
  ('whmedia_project', 3, 'user', 6),
  ('whmedia_project', 4, 'user', 1),
  ('whmedia_project', 4, 'user', 3),
  ('whmedia_project', 4, 'user', 4),
  ('whmedia_project', 4, 'user', 7),
  ('whmedia_project', 4, 'user', 8),
  ('whmedia_project', 5, 'user', 3),
  ('whmedia_project', 5, 'user', 8),
  ('whmedia_project', 6, 'user', 1),
  ('whmedia_project', 6, 'user', 5),
  ('whmedia_project', 7, 'user', 4),
  ('whmedia_project', 8, 'user', 3),
  ('whmedia_project', 8, 'user', 5),
  ('whmedia_project', 8, 'user', 7),
  ('whmedia_project', 9, 'user', 1),
  ('whmedia_project', 9, 'user', 6),
  ('whmedia_project', 9, 'user', 7),
  ('whmedia_project', 10, 'user', 8),
  ('whmedia_project', 11, 'user', 3),
  ('whmedia_project', 11, 'user', 4),
  ('whmedia_project', 12, 'user', 1),
  ('whmedia_project', 12, 'user', 5),
  ('whmedia_project', 12, 'user', 6),
  ('whmedia_project', 13, 'user', 4),
  ('whmedia_project', 13, 'user', 7),
  ('whmedia_project', 14, 'user', 3),
  ('whmedia_project', 15, 'user', 1),
  ('whmedia_project', 15, 'user', 4),
  ('whmedia_project', 15, 'user', 6),
  ('whmedia_project', 15, 'user', 8),
  ('whmedia_project', 16, 'user', 5),
  ('whmedia_project', 17, 'user', 3),
  ('whmedia_project', 17, 'user', 6),
  ('whmedia_project', 18, 'user', 1);

INSERT INTO engine4_whcomments_comments (parent_id, resource_type, resource_id, poster_type, poster_id, body, creation_date, like_count, lt, rt, deleted)
VALUES
  (NULL, 'whmedia_project', 1, 'user', 4, 'Wow, those colors!', NOW() - INTERVAL 1 DAY + INTERVAL 1 HOUR, 0, 1, 2, 0),
  (NULL, 'whmedia_project', 1, 'user', 5, 'Where is this?', NOW() - INTERVAL 1 DAY + INTERVAL 2 HOUR, 0, 3, 4, 0),
  (NULL, 'whmedia_project', 1, 'user', 3, 'Pier 7, around 6pm.', NOW() - INTERVAL 1 DAY + INTERVAL 3 HOUR, 0, 5, 6, 0),
  (NULL, 'whmedia_project', 2, 'user', 3, 'Love the reflections.', NOW() - INTERVAL 2 DAY + INTERVAL 1 HOUR, 0, 7, 8, 0),
  (NULL, 'whmedia_project', 4, 'user', 7, 'Perfect timing.', NOW() - INTERVAL 4 DAY + INTERVAL 1 HOUR, 0, 9, 10, 0),
  (NULL, 'whmedia_project', 4, 'user', 8, 'Wallpaper material.', NOW() - INTERVAL 4 DAY + INTERVAL 2 HOUR, 0, 11, 12, 0),
  (NULL, 'whmedia_project', 5, 'user', 8, 'Who''s the artist?', NOW() - INTERVAL 5 DAY + INTERVAL 1 HOUR, 0, 13, 14, 0),
  (NULL, 'whmedia_project', 9, 'user', 1, 'Adding this to my list.', NOW() - INTERVAL 9 DAY + INTERVAL 1 HOUR, 0, 15, 16, 0),
  (NULL, 'whmedia_project', 9, 'user', 6, 'Their croissants too!', NOW() - INTERVAL 9 DAY + INTERVAL 2 HOUR, 0, 17, 18, 0),
  (NULL, 'whmedia_project', 12, 'user', 4, 'Vertigo just looking at it.', NOW() - INTERVAL 12 DAY + INTERVAL 1 HOUR, 0, 19, 20, 0),
  (NULL, 'whmedia_project', 15, 'user', 3, 'Was there too!', NOW() - INTERVAL 15 DAY + INTERVAL 1 HOUR, 0, 21, 22, 0),
  (NULL, 'whmedia_project', 15, 'user', 7, 'Best night of the summer.', NOW() - INTERVAL 15 DAY + INTERVAL 2 HOUR, 0, 23, 24, 0);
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
  ('whmedia_project', 1, 'user', 3, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'sunset'), NOW() - INTERVAL 1 DAY),
  ('whmedia_project', 1, 'user', 3, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'travel'), NOW() - INTERVAL 1 DAY),
  ('whmedia_project', 2, 'user', 4, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'city'), NOW() - INTERVAL 2 DAY),
  ('whmedia_project', 2, 'user', 4, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'night'), NOW() - INTERVAL 2 DAY),
  ('whmedia_project', 3, 'user', 5, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'travel'), NOW() - INTERVAL 3 DAY),
  ('whmedia_project', 3, 'user', 5, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'nature'), NOW() - INTERVAL 3 DAY),
  ('whmedia_project', 4, 'user', 6, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'sunset'), NOW() - INTERVAL 4 DAY),
  ('whmedia_project', 4, 'user', 6, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'photography'), NOW() - INTERVAL 4 DAY),
  ('whmedia_project', 5, 'user', 7, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'art'), NOW() - INTERVAL 5 DAY),
  ('whmedia_project', 5, 'user', 7, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'city'), NOW() - INTERVAL 5 DAY),
  ('whmedia_project', 6, 'user', 8, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'travel'), NOW() - INTERVAL 6 DAY),
  ('whmedia_project', 6, 'user', 8, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'nature'), NOW() - INTERVAL 6 DAY),
  ('whmedia_project', 7, 'user', 3, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'night'), NOW() - INTERVAL 7 DAY),
  ('whmedia_project', 7, 'user', 3, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'city'), NOW() - INTERVAL 7 DAY),
  ('whmedia_project', 8, 'user', 4, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'nature'), NOW() - INTERVAL 8 DAY),
  ('whmedia_project', 8, 'user', 4, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'hiking'), NOW() - INTERVAL 8 DAY),
  ('whmedia_project', 9, 'user', 5, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'food'), NOW() - INTERVAL 9 DAY),
  ('whmedia_project', 9, 'user', 5, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'coffee'), NOW() - INTERVAL 9 DAY),
  ('whmedia_project', 10, 'user', 6, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'music'), NOW() - INTERVAL 10 DAY),
  ('whmedia_project', 11, 'user', 7, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'food'), NOW() - INTERVAL 11 DAY),
  ('whmedia_project', 12, 'user', 8, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'city'), NOW() - INTERVAL 12 DAY),
  ('whmedia_project', 12, 'user', 8, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'photography'), NOW() - INTERVAL 12 DAY),
  ('whmedia_project', 13, 'user', 3, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'nature'), NOW() - INTERVAL 13 DAY),
  ('whmedia_project', 14, 'user', 4, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'nature'), NOW() - INTERVAL 14 DAY),
  ('whmedia_project', 14, 'user', 4, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'photography'), NOW() - INTERVAL 14 DAY),
  ('whmedia_project', 15, 'user', 5, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'music'), NOW() - INTERVAL 15 DAY),
  ('whmedia_project', 15, 'user', 5, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'night'), NOW() - INTERVAL 15 DAY),
  ('whmedia_project', 16, 'user', 6, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'hiking'), NOW() - INTERVAL 16 DAY),
  ('whmedia_project', 16, 'user', 6, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'travel'), NOW() - INTERVAL 16 DAY),
  ('whmedia_project', 17, 'user', 7, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'travel'), NOW() - INTERVAL 17 DAY),
  ('whmedia_project', 18, 'user', 8, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = 'nature'), NOW() - INTERVAL 18 DAY);
INSERT INTO engine4_whmedia_followhashtag (hashtag_id, follower_id)
VALUES
  ((SELECT tag_id FROM engine4_core_tags WHERE text = 'travel'), 1),
  ((SELECT tag_id FROM engine4_core_tags WHERE text = 'music'), 1),
  ((SELECT tag_id FROM engine4_core_tags WHERE text = 'nature'), 3),
  ((SELECT tag_id FROM engine4_core_tags WHERE text = 'food'), 5);
