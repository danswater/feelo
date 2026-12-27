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
| REQ-05 | docker/db/init.sh:19-41, docker/db/app-schema.sql | table count; `api/auth` login | 105 tables; 1 user; login returns token + User |
| REQ-06 | docker-compose.yml:29 (named volume; initdb runs on empty volume only) | `docker compose restart db`, row counts | users=1, api_auth=1 before and after |
| REQ-07 | docker-compose.yml:8-13, .env.example, .gitignore | `git check-ignore .env` | `.env` ignored; example holds placeholders |
| REQ-08 | services/application/modules/Api/Library/Db.php:10; callers at ActivityfeedController.php:76, CommentController.php:377, GetlikespostsController.php:89, LikeController.php:74, MypostsController.php:68, UserprofilepostsController.php:82, controllers/database.php:3 | `POST proxy.php?url=api/comment` with token | `{"Comments":null,"comment_count":"0"}`, no connection error |
| REQ-09 | index.php:19 | `curl localhost:8080/ \| grep services_url` | `services_url = '/proxy.php?url='` |
| REQ-10 | proxy.php:89 | `POST proxy.php?url=api/auth` | backend JSON returned |
| REQ-11 | existing behaviour (proxy.php `die()`) | stop db, `POST api/auth` | `Error: "" - Code: 0`; no credentials in body |
| REQ-12 | AGENTS.md "Running and verifying", "Known pitfalls" | read | start command, URL, login and reseed documented; `/feelo/` pitfall removed |
| INV-1 | settings/database.php, Api/Library/Db.php | `git grep -nE "db_(pass\|user)\s*=\s*'"` in Api | none |
| INV-2 | all touched files | `git grep` for the known passwords in touched files | none |
| INV-3 | index.php:19, proxy.php:89 | `git grep SERVER_ADDR -- index.php proxy.php` | none |
| INV-4 | — | `git diff --stat` | only allowed paths; `app/build/` and core modules untouched |
| Browser check | — | — | NOT VERIFIED: no browser tools in this session; the user will check manually |

Rulings:
- `Ruling: remove hard-coded "yambai." schema prefixes from live raw-SQL queries - otherwise those queries ignore DB_NAME - cost if wrong: none locally; prod used the yambai schema as the connection default anyway.`
- `Ruling: seed from per-module settings/my.sql, not the top-level settings/my.sql - the top-level file is a stale 4.0.0 bundle missing 4.2.x columns - cost if wrong: an upgrade-only column could still be missing.`
- `Ruling: add docker/db/app-schema.sql with engine4_whmedia_follow.pending_approval - login needs it and no source defines it - cost if wrong: column type differs from prod (tinyint(1) default 0 inferred from code).`
- `Ruling: keep apt --allow-unauthenticated - stretch archive keys are expired (EXPKEYSIG), so no signed install path exists - cost if wrong: a tampered package on the local dev build.`

Spec amendment (user-approved): REQ-05/06 changed from importing `wazzup2day.sql` (truncated) to a clean schema plus a seeded login.

## Review

- Level: medium, one fresh general-purpose reviewer, two-pass; coverage complete per its `Checked:` list.
- Verdict: no blocking defects.
- Rejected: "remove `--allow-unauthenticated` from docker/web/Dockerfile" — tried it; the build fails with EXPKEYSIG because the Debian 9 archive keys have expired.
- The reviewer could not verify REQ-11 under its read-only scope; the author verified it afterwards (row above).
- The reviewer asked to check that init.sh is committed as 100755: confirmed at commit.
