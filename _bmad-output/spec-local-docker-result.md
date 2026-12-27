---
title: "Run feelo locally under Docker"
ticket: ""
source: "_bmad-output/spec-local-docker.md"
status: built
interactive: true
review: "medium"
baseline_revision: "4bbaa6bdcfae22ad14ded4c7f3b35b54cbfd368c"
---

# Result: Run feelo locally under Docker

Start: `cp .env.example .env && docker compose up -d --build` → http://localhost:8080/ (login `admin@example.com` / `password`).

## Verification & AC Proof

All checks ran against a fresh volume (`docker compose down -v && docker compose up -d --build`) on an arm64 Mac, Docker 29.9.3.

| ID | Implementation (file:line) | Executed Test / Command | Observed Result |
|---|---|---|---|
| REQ-01 | docker-compose.yml:2, docker-compose.yml:20 | `docker compose ps` | web Up; db Up (healthy) |
| REQ-02 | docker/web/Dockerfile:15-16, docker-compose.yml:5 | `curl localhost:8080/` | 200; SPA HTML |
| REQ-03 | docker/web/Dockerfile:14 | `php -v`; `php -m` | PHP 5.6.40; curl gd mysql mysqli pdo_mysql |
| REQ-04 | docker-compose.yml:22 | `SELECT @@sql_mode` | `''` |
| REQ-05 | docker/db/init.sh:19-50, docker/db/app-schema.sql | table count; `api/auth` login | 105 tables at 1b98a0d; admin login returns token + User (7 users once REQ-13 seeds demo content) |
| REQ-06 | docker-compose.yml (named volume `db-data`; initdb runs on empty volume only) | `docker compose restart db`, row counts | users=1, api_auth=1 before and after (at 1b98a0d) |
| REQ-07 | docker-compose.yml:8-13, .env.example, .gitignore | `git check-ignore .env` | `.env` ignored; example holds placeholders |
| REQ-08 | services/application/modules/Api/Library/Db.php:10; callers at ActivityfeedController.php:76, CommentController.php:377, GetlikespostsController.php:89, LikeController.php:74, MypostsController.php:68, UserprofilepostsController.php:82, controllers/database.php:3 | `POST proxy.php?url=api/comment` with token | `{"Comments":null,"comment_count":"0"}`, no connection error |
| REQ-09 | index.php:19 | `curl localhost:8080/ \| grep services_url` | `services_url = '/proxy.php?url='` |
| REQ-10 | proxy.php:89 | `POST proxy.php?url=api/auth` | backend JSON returned |
| REQ-11 | existing behaviour (proxy.php `die()`) | stop db, `POST api/auth` | `Error: "" - Code: 0`; no credentials in body |
| REQ-12 | AGENTS.md "Running and verifying", "Known pitfalls" | read | start command, URL, login and reseed documented; `/feelo/` pitfall removed |
| INV-1 | settings/database.php, Api/Library/Db.php | `git grep -nE "db_(pass\|user)\s*=\s*'"` in Api | none |
| INV-2 | all touched files | `git grep` for the known passwords in touched files | none |
| INV-3 | index.php:19, proxy.php:89 | `git grep SERVER_ADDR -- index.php proxy.php` | none |
| INV-4 (amended) | — | `git diff --stat master` | only allowed paths; core modules untouched; `app/` changes limited to the REQ-14 and REQ-16 files |
| REQ-13 | docker/seed/gen_seed_data.py, docker/db/seed-data.sql, docker/db/init.sh:50 | fresh volume; SQL checks; `POST api/follow` as maya → omar; `api-2/comment createComment` reply as leo to comment 1 | users 1,3–8; 8 allow rows each; follow `is_followed:1, pending_approval:0`; reply at lt 2/rt 3, 0 cross-post nested nodes; 18 `NULL` + 18 `original` post files; api-2 featured ids = admin-liked posts (1,2,4,6,9,12,15,18) |
| REQ-14 | app/filters/ImagePathFilter.js, app/build/yamba.min.js | `curl /services/public/seed/posts/post-01.jpg`; activity feed | 200 image/jpeg; feed returns `public/seed/posts/...` paths; bundle has no `yamba.rocks` (review) |
| REQ-16 | app/services/BaseServices.js (`_isTokenRejected`, `_request`), app/build/yamba.min.js | headless Chromium (playwright on the compose network): log in as maya, `DELETE FROM engine4_api_auth`, reload | before: 145+ looping `api/activityfeed` calls, empty page; after: 3 calls, `USER` cookie removed, login page shown, re-login shows 10 feed items; bundle diff = only this change |
| REQ-15 | docker-compose.yml:5-12, docker/web/entrypoint.sh:7-8 | `docker compose ps`; curl LAN IP:8080; `api-2/project delete` of post 18 | `127.0.0.1:8080->80/tcp`; LAN refused; tracked `post-18.jpg` kept, mode 644, `git status docker/seed/media` clean |
| Browser check | — | headless Chromium (playwright) | login → `#!/main/activity-feed` renders posts, images, avatars, likes, comments |

Rulings:
- `Ruling: remove hard-coded "yambai." schema prefixes from live raw-SQL queries - otherwise those queries ignore DB_NAME - cost if wrong: none locally; prod used the yambai schema as the connection default anyway.`
- `Ruling: seed from per-module settings/my.sql, not the top-level settings/my.sql - the top-level file is a stale 4.0.0 bundle missing 4.2.x columns - cost if wrong: an upgrade-only column could still be missing.`
- `Ruling: add docker/db/app-schema.sql with engine4_whmedia_follow.pending_approval - login needs it and no source defines it - cost if wrong: column type differs from prod (tinyint(1) default 0 inferred from code).`
- `Ruling: keep apt --allow-unauthenticated - stretch archive keys are expired (EXPKEYSIG), so no signed install path exists - cost if wrong: a tampered package on the local dev build.`

Spec amendment (user-approved): REQ-05/06 changed from importing `wazzup2day.sql` (truncated) to a clean schema plus a seeded login.

Spec amendment (user-approved, 2026-12-27): INV-4 allows the REQ-14 and REQ-16 frontend changes; REQ-13–16 added for the demo seed, host-relative images, and the code-review fixes.

- `Ruling: add engine4_api_pushnotifications to docker/db/app-schema.sql - a direct follow (reachable once seeded users are public) fails without it - cost if wrong: column types differ from prod (inferred from Api/Model/DbTable/PushNotifications.php).`

## Review

- Level: medium, one fresh general-purpose reviewer, two-pass; coverage complete per its `Checked:` list.
- Verdict: no blocking defects.
- Rejected: "remove `--allow-unauthenticated` from docker/web/Dockerfile" — tried it; the build fails with EXPKEYSIG because the Debian 9 archive keys have expired.
- The reviewer could not verify REQ-11 under its read-only scope; the author verified it afterwards (row above).
- The reviewer asked to check that init.sh is committed as 100755: confirmed at commit.

## Code Review

### 2026-12-27

**Code review complete.** 2 `decision-needed`, 7 `patch`, 3 `defer`, 2 rejected. Level medium, branch `chore/local-docker` vs `master` (4bbaa6b..1d0e394), sharded: 4 cluster reviewers + 1 seam reviewer, cleanroom checkout.

- [x] [Review][Decision] Spec and result do not cover commit 1d0e394 [Spec conflict] — resolved: option 1 (spec amended; REQ-13–15 and rows added). — INV-4 forbids changing `app/build/yamba.min.js`; 1d0e394 changes the bundle, map, `app/filters/ImagePathFilter.js` and `app/views/directives/user/follow-info.php` with no amendment. Result rows REQ-05 ("1 user"), REQ-06 ("users=1") and INV-4 ("app/build/ untouched") are now false (init.sh loads seed-data.sql: 7 users). Options: (1) amend INV-4 and the allowed-path list with your approval, add verification rows for the seed data and image URLs; (2) revert the frontend part of 1d0e394. Recommended: 1 — the bundle change is needed for images to load locally, and the bundle is verified in sync with sources.
- [x] [Review][Decision] `services/svc/conf/database.php:3-9` still hardcodes DB host, user, password and schema — breaks INV-1 and the 1b98a0d claim "Read all DB credentials from DB_* env vars". Five web-reachable scripts include it (`services/svc/{login,getBox,getActivityFeed,getUserPosts,getFriendsList}.php`); the SPA calls none of them. `services/svc/` is outside the AGENTS.md edit list. Options: (1) read `DB_*` via getenv there; (2) delete `services/svc/` as dead code; (3) record it as out of scope in the spec. Recommended: 1 — smallest change that removes the committed password; then decide on deletion separately. Resolved: option 1 — reads `DB_*` like settings/database.php; `GET /services/svc/getBox.php` connects (fails later on its own missing request params).
- [x] [Review][Patch] Publish the web port on loopback only (`"127.0.0.1:8080:80"`); now any host on the network reaches the app with public seed logins [docker-compose.yml:5]
- [x] [Review][Patch] Seed `engine4_authorization_allow` rows (user view/comment for member, network, registered, everyone) for admin and the 6 demo users; without them every user is private and follows become requests [docker/seed/gen_seed_data.py:92]
- [x] [Review][Patch] Use one `lt`/`rt` counter across all seeded comments; Whcomments keeps one nested set for the whole table, so a reply to a seeded comment corrupts other posts' trees [docker/seed/gen_seed_data.py:135]
- [x] [Review][Patch] Stop bind-mounting `docker/seed/media` read-write into `services/public/seed`; the entrypoint `chmod -R` makes tracked JPEGs world-writable and deleting a seeded post unlinks the tracked file. Mount it read-only elsewhere and copy it into `services/public/seed` at startup [docker-compose.yml:9]
- [x] [Review][Patch] Say in `.env.example` that `DB_PORT` must stay 3306 (the db container's internal port), or remove it; other values break both connection paths [.env.example:3]
- [x] [Review][Patch] Start demo user ids at 3; `Api2/Model/DbTable/Projects.php:15,37,62` treat poster_id 2 as admin, so maya's likes feature posts in `api-2/featuredfeed` [docker/seed/gen_seed_data.py:9]
- [x] [Review][Patch] Seed post files in Whmedia's shape (main row `type NULL` + `original` child); `Whmedia_Model_Media::getFile()` dereferences null on SocialEngine-rendered media pages [docker/seed/gen_seed_data.py:107]
- [x] [Review][Defer] `app/views/modal/trending.php:42-78` hardcode `http://yamba.rocks` image URLs [app/views/modal/trending.php:42] — deferred: pre-existing static placeholders outside the diff; the files do not exist locally either.
- [x] [Review][Defer] APNs passphrase hardcoded; removed DB passwords remain in git history [services/application/modules/Api/Library/PushNotifications.php:7] — deferred: pre-existing; rotate any credential that was live.
- [x] [Review][Defer] `api-2/project` delete does not check project ownership [services/application/modules/Api2/Api/Project.php:899] — deferred: pre-existing authorization defect outside the diff.

Rejected:
- Commented-out `yamba.rocks` template in `app/directives/user/FollowDirective.js:31` — no runtime effect.
- Avatar storage rows picked up by the parent_id-only media lookup — low impact: the avatar main row has `type NULL` and is skipped (`Api/Api/Whmedia.php:265`).
