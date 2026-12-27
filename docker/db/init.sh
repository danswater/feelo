#!/bin/bash
# Run by the mariadb entrypoint on first start (empty volume) only.
# Builds a clean SocialEngine 4.2.x schema from the module install files and
# seeds one login plus demo content. The committed wazzup2day.sql dump is truncated and unusable.

set -euo pipefail

M=/seed/modules

docker_process_sql() {
  mysql --protocol=socket -u"$MYSQL_USER" -p"$MYSQL_PASSWORD" "$MYSQL_DATABASE"
}

seed() {
  echo "seed: ${1#/seed/}"
  docker_process_sql < "$1"
}

# Order matters: later files insert into earlier modules' tables.
for m in Core Storage Authorization Activity User Announcement Fields Invite \
         Messages Network Payment Whcore Whmedia Whcomments \
         Mediamasonry Grandopening Api; do
  seed "$M/$m/settings/my.sql"
done

for f in Api/settings/my-install.sql Api2/settings/my-install.sql Whcomments/settings/my-install.sql; do
  seed "$M/$f"
done

seed /seed/app-schema.sql

echo "seed: module registry + local login"
docker_process_sql <<'SQL'
INSERT IGNORE INTO engine4_core_modules (name, title, description, version, enabled, type) VALUES
  ('whmedia',      'Media Plugin',         '', '4.2.7p2', 1, 'extra'),
  ('mediamasonry', 'Media Addon: Masonry', '', '4.2.7p1', 1, 'extra'),
  ('grandopening', 'Grand Opening',        '', '4.3.0p1', 1, 'extra');

SET @salt = '1234567';
INSERT INTO engine4_users
  (email, username, displayname, password, salt, level_id, enabled, verified,
   approved, creation_date, creation_ip, modified_date)
VALUES
  ('admin@example.com', 'admin', 'Local Admin',
   MD5(CONCAT((SELECT value FROM engine4_core_settings WHERE name = 'core.secret'), 'password', @salt)),
   @salt, 1, 1, 1, 1, NOW(), 0, NOW());
SQL

# Demo users, posts, follows, likes, comments and hashtags (needs user 1).
seed /seed/seed-data.sql
