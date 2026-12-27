#!/usr/bin/env python3
"""Writes docker/db/seed-data.sql to stdout.

Regenerate after editing: python3 docker/seed/gen_seed_data.py > docker/db/seed-data.sql
"""
import sys

# Data below uses logical ids: 1 = admin, 2..7 = demo users. uid() maps them to
# real user_ids 1, 3..8: Api2 featured queries hardcode poster_id IN (1,2) as
# admins (Api2/Model/DbTable/Projects.php), so no demo user may be user 2.
def uid(n):
    return n if n == 1 else n + 1


users = [  # logical id, username, displayname, email
    (2, "maya", "Maya Reyes", "maya@example.com"),
    (3, "leo", "Leo Cruz", "leo@example.com"),
    (4, "aiko", "Aiko Tanaka", "aiko@example.com"),
    (5, "sam", "Sam Okafor", "sam@example.com"),
    (6, "nina", "Nina Petrova", "nina@example.com"),
    (7, "omar", "Omar Haddad", "omar@example.com"),
]

# (owner, title, description, tags, days_ago)
posts = [
    (2, "Sunset", "Last light over the bay tonight.", ["sunset", "travel"], 1),
    (3, "Night City", "Downtown after the rain.", ["city", "night"], 2),
    (4, "Coastline", "Walked the whole cliff path today.", ["travel", "nature"], 3),
    (5, "Golden Hour", "Ten minutes of perfect light.", ["sunset", "photography"], 4),
    (6, "Street Art", "New mural on 5th street.", ["art", "city"], 5),
    (7, "Blue Lagoon", "Water this blue should be illegal.", ["travel", "nature"], 6),
    (2, "Neon", "Signs from the night market.", ["night", "city"], 7),
    (3, "Forest Walk", "Morning trail, no one else around.", ["nature", "hiking"], 8),
    (4, "Cafe", "Best flat white in town.", ["food", "coffee"], 9),
    (5, "Vinyl", "Found this gem at the record fair.", ["music"], 10),
    (6, "Market", "Saturday produce haul.", ["food"], 11),
    (7, "Skyline", "View from the 40th floor.", ["city", "photography"], 12),
    (2, "Garden", "The tomatoes finally came in.", ["nature"], 13),
    (3, "Bloom", "Spring is early this year.", ["nature", "photography"], 14),
    (4, "Festival", "Lights, music, everyone.", ["music", "night"], 15),
    (5, "Hike", "Summit before sunrise.", ["hiking", "travel"], 16),
    (6, "Road Trip", "Day three, still no plan.", ["travel"], 17),
    (7, "Lake", "Still water, still mind.", ["nature"], 18),
]

# follower -> followed (engine4_whmedia_follow: user_id is followed, follower_id follows)
follows = [(1, u) for u in range(2, 8)] + [
    (2, 3), (2, 4), (3, 2), (3, 5), (4, 2), (4, 6),
    (5, 7), (6, 2), (6, 7), (7, 3), (2, 1), (3, 1),
]

# post_index (1-based) -> likers. Admin (level 1) likes make a post "featured".
likes = {
    1: [1, 3, 4, 5], 2: [1, 2, 6], 3: [2, 5], 4: [1, 2, 3, 6, 7], 5: [2, 7],
    6: [1, 4], 7: [3], 8: [2, 4, 6], 9: [1, 5, 6], 10: [7], 11: [2, 3],
    12: [1, 4, 5], 13: [3, 6], 14: [2], 15: [1, 3, 5, 7], 16: [4], 17: [2, 5], 18: [1],
}

comments = {  # post_index -> [(poster, body)]
    1: [(3, "Wow, those colors!"), (4, "Where is this?"), (2, "Pier 7, around 6pm.")],
    2: [(2, "Love the reflections.")],
    4: [(6, "Perfect timing."), (7, "Wallpaper material.")],
    5: [(7, "Who's the artist?")],
    9: [(1, "Adding this to my list."), (5, "Their croissants too!")],
    12: [(3, "Vertigo just looking at it.")],
    15: [(2, "Was there too!"), (6, "Best night of the summer.")],
}

tag_follows = [(1, "travel"), (1, "music"), (2, "nature"), (4, "food")]


def q(s):
    return "'" + s.replace("\\", "\\\\").replace("'", "''") + "'"


out = []
w = out.append
w("-- Local demo content: 6 users, 18 photo posts, follows, likes, comments,")
w("-- hashtags. Generated; loaded by init.sh after the admin login exists.")
w("-- Images live in docker/seed/media, copied to services/public/seed at web start.")
w("-- Every seeded user's password is 'password'.")
w("")
w("SET @secret = (SELECT value FROM engine4_core_settings WHERE name = 'core.secret');")
w("SET @salt = '1234567';")
w("")

# Avatars: main file id = user_id, thumb.profile child = user_id + 10.
w("-- Profile photos: a main file plus the thumb.profile child the API reads.")
rows = []
for n in range(1, 8):
    u = uid(n)
    p = q(f"public/seed/avatars/avatar-{n}.jpg")
    rows.append(f"  ({u}, NULL, NULL, 'user', {u}, {u}, NOW(), NOW(), {p}, 'jpg', 'avatar-{n}.jpg', 'image', 'jpeg', 0, '')")
    rows.append(f"  ({u + 10}, {u}, 'thumb.profile', 'user', {u}, {u}, NOW(), NOW(), {p}, 'jpg', 'avatar-{n}.jpg', 'image', 'jpeg', 0, '')")
w("INSERT INTO engine4_storage_files")
w("  (file_id, parent_file_id, type, parent_type, parent_id, user_id, creation_date, modified_date, storage_path, extension, name, mime_major, mime_minor, size, hash)")
w("VALUES\n" + ",\n".join(rows) + ";")
w("")

w("INSERT INTO engine4_users")
w("  (user_id, email, username, displayname, password, salt, photo_id, level_id, enabled, verified, approved, creation_date, creation_ip, modified_date)")
w("VALUES\n" + ",\n".join(
    f"  ({uid(n)}, {q(email)}, {q(un)}, {q(dn)}, MD5(CONCAT(@secret, 'password', @salt)), @salt, {uid(n)}, 4, 1, 1, 1, NOW() - INTERVAL 30 DAY, 0, NOW())"
    for n, un, dn, email in users) + ";")
w("UPDATE engine4_users SET photo_id = 1 WHERE user_id = 1;")
# User_Model_User::_postInsert() writes these on a normal signup; raw INSERTs skip
# it, and without them every demo profile is private (follows become requests).
# Admin's rows come from User/settings/my.sql.
w("INSERT INTO engine4_authorization_allow (resource_type, resource_id, action, role, value)")
w("VALUES\n" + ",\n".join(
    f"  ('user', {uid(n)}, '{a}', '{r}', 1)"
    for n, *_ in users for a in ("view", "comment")
    for r in ("member", "network", "registered", "everyone")) + ";")
w("")

w("-- Posts. Each has one media row (cover_file_id) and, as Whmedia_Api_Core creates")
w("-- them, a main image file (type NULL) plus its 'original' child.")
proj, media, files, stream = [], [], [], []
for i, (owner, title, desc, _tags, days) in enumerate(posts, 1):
    when = f"NOW() - INTERVAL {days} DAY"
    proj.append(f"  ({i}, {uid(owner)}, 1, {q(title)}, {q(desc)}, {when}, {(i * 37) % 250 + 12}, 'user', 1, NULL, 1)")
    media.append(f"  ({i}, {q(title)}, '', {i}, NULL, 0, {when}, '')")
    p = q(f"public/seed/posts/post-{i:02d}.jpg")
    files.append(f"  ({100 + i}, NULL, NULL, 'whmedia_media', {i}, {uid(owner)}, {when}, {when}, {p}, 'jpg', 'post-{i:02d}.jpg', 'image', 'jpeg', 0, '')")
    files.append(f"  ({200 + i}, {100 + i}, 'original', 'whmedia_media', {i}, {uid(owner)}, {when}, {when}, {p}, 'jpg', 'post-{i:02d}.jpg', 'image', 'jpeg', 0, '')")
    stream.append(f"  ({uid(owner)}, {i}, {when})")
w("INSERT INTO engine4_whmedia_projects")
w("  (project_id, user_id, category_id, title, description, creation_date, project_views, owner_type, search, cover_file_id, is_published)")
w("VALUES\n" + ",\n".join(proj) + ";")
w("INSERT INTO engine4_whmedia_medias (media_id, title, description, project_id, code, `order`, creation_date, is_url)")
w("VALUES\n" + ",\n".join(media) + ";")
w("UPDATE engine4_whmedia_projects SET cover_file_id = project_id WHERE project_id BETWEEN 1 AND %d;" % len(posts))
w("INSERT INTO engine4_storage_files")
w("  (file_id, parent_file_id, type, parent_type, parent_id, user_id, creation_date, modified_date, storage_path, extension, name, mime_major, mime_minor, size, hash)")
w("VALUES\n" + ",\n".join(files) + ";")
w("INSERT INTO engine4_whmedia_stream (user_id, project_id, creation_date)")
w("VALUES\n" + ",\n".join(stream) + ";")
w("")

w("INSERT INTO engine4_whmedia_follow (user_id, follower_id, creation_date)")
w("VALUES\n" + ",\n".join(f"  ({uid(followed)}, {uid(follower)}, NOW() - INTERVAL 20 DAY)" for follower, followed in follows) + ";")
w("")

w("INSERT INTO engine4_core_likes (resource_type, resource_id, poster_type, poster_id)")
w("VALUES\n" + ",\n".join(
    f"  ('whmedia_project', {pid}, 'user', {uid(u)})" for pid, us in likes.items() for u in us) + ";")
w("")

# Whcomments keeps ONE nested set over the whole table (new roots go at MAX(rt)+1,
# replies shift lt/rt table-wide), so lt/rt must not restart per post.
crow = []
lt = 1
for pid, cs in comments.items():
    days = posts[pid - 1][4]
    for k, (poster, body) in enumerate(cs):
        crow.append(f"  (NULL, 'whmedia_project', {pid}, 'user', {uid(poster)}, {q(body)}, NOW() - INTERVAL {days} DAY + INTERVAL {k + 1} HOUR, 0, {lt}, {lt + 1}, 0)")
        lt += 2
w("INSERT INTO engine4_whcomments_comments (parent_id, resource_type, resource_id, poster_type, poster_id, body, creation_date, like_count, lt, rt, deleted)")
w("VALUES\n" + ",\n".join(crow) + ";")
for pid, cs in comments.items():
    w(f"UPDATE engine4_whmedia_projects SET comment_count = {len(cs)} WHERE project_id = {pid};")
w("")

all_tags = sorted({t for p in posts for t in p[3]})
w("INSERT IGNORE INTO engine4_core_tags (text)")
w("VALUES " + ", ".join(f"({q(t)})" for t in all_tags) + ";")
tm = []
for i, (owner, _t, _d, tags, days) in enumerate(posts, 1):
    for t in tags:
        tm.append(f"  ('whmedia_project', {i}, 'user', {uid(owner)}, 'core_tag', (SELECT tag_id FROM engine4_core_tags WHERE text = {q(t)}), NOW() - INTERVAL {days} DAY)")
w("INSERT INTO engine4_core_tagmaps (resource_type, resource_id, tagger_type, tagger_id, tag_type, tag_id, creation_date)")
w("VALUES\n" + ",\n".join(tm) + ";")
w("INSERT INTO engine4_whmedia_followhashtag (hashtag_id, follower_id)")
w("VALUES\n" + ",\n".join(
    f"  ((SELECT tag_id FROM engine4_core_tags WHERE text = {q(t)}), {uid(u)})" for u, t in tag_follows) + ";")

sys.stdout.write("\n".join(out) + "\n")
