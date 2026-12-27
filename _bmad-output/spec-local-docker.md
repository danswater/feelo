---
title: Run feelo locally under Docker
source: chat — "lets do Docker", "review and align the mismatch", "read from env and remove password"
references:
  - AGENTS.md
---

# Run feelo locally under Docker

## Intent & Invariants

Run the whole app (AngularJS SPA, `proxy.php`, SocialEngine 4.2.7 backend, database) with one `docker compose` command on an arm64 Mac, with every DB credential read from environment variables and the SPA → proxy → backend path working inside a container.

- INV-1: The system shall read every database host, port, name, user and password used by `services/` from the `DB_*` environment variables.
- INV-2: The repository shall not contain a database password in any file the change touches.
- INV-3: The SPA shall not build any URL from `$_SERVER['SERVER_ADDR']`.
- INV-4: The change shall leave the frontend bundle `app/build/yamba.min.js` and all non-`Api`/`Api2`/`Wh*` backend code unmodified.

**Out of scope:** a Grunt/Node container; production deployment; upgrading PHP, SocialEngine or AngularJS; removing `.openshift/`, `my.sql`, `phpinfo.php`, `shell_exec_test.php`, `SQLyogTunnel.php`; fixing app bugs beyond what blocks the login page from loading.

**Must not change:** `components/`, SocialEngine core modules, libraries and externals.

## Requirements

- REQ-01: WHEN the user runs `docker compose up` from the repo root, the system shall start a `php:5.6-apache` web container and a `mariadb:10.3` database container.
- REQ-02: The web container shall serve the repo root at `http://localhost:8080/`, with `mod_rewrite` enabled and `.htaccess` overrides honoured.
- REQ-03: The web container shall provide the PHP extensions the backend uses: `mysql`, `mysqli`, `pdo_mysql`, `gd`, `curl`.
- REQ-04: The database container shall run with an empty `sql_mode`.
- REQ-05: WHEN the database volume is empty, the database container shall build the schema in `DB_NAME` from the SocialEngine and custom module `settings/my.sql` install files, and shall seed one login (`admin@example.com` / `password`). *(Amended 2026-12-27 with user approval: `wazzup2day.sql` is truncated and has no `engine4_users`.)*
- REQ-06: WHEN the database volume already holds data, the system shall not re-run the seed.
- REQ-07: `docker-compose.yml` shall pass `DB_HOST`, `DB_PORT`, `DB_NAME`, `DB_USER`, `DB_PASSWORD` and `BACKEND_URL` to the web container from a git-ignored `.env`, and the repo shall provide `.env.example` with placeholder values.
- REQ-08: Every `Api` controller that opens its own MySQL connection shall obtain host, user, password and schema from one shared helper that reads the `DB_*` environment variables.
- REQ-09: `index.php` shall set `services_url` to the relative path `/proxy.php?url=`.
- REQ-10: `proxy.php` shall prefix forwarded requests with `BACKEND_URL`, defaulting to `http://localhost/services/` when the variable is unset.
- REQ-11: IF the web container cannot reach the database, THEN the backend shall fail with its existing error behaviour, and the system shall not expose credentials in the response.
- REQ-12: `AGENTS.md` shall replace the Docker TODO with the verified start command and URL, and shall drop the path-mismatch pitfall.

## Verification

No automated test suite exists; verify live.

- REQ-01–04: `docker compose up -d --build`; `docker compose ps` shows both services running; `docker compose exec web php -v` reports 5.6; `php -m` lists the REQ-03 extensions; `SELECT @@sql_mode` returns empty.
- REQ-05/06: after first start, `DB_NAME` holds the `engine4_*` tables, including `engine4_users` with the seeded login; `POST proxy.php?url=api/auth` with that login returns a token; `docker compose restart db` leaves row counts unchanged.
- REQ-02/09/10: `curl -s localhost:8080/` returns the SPA HTML with `services_url = '/proxy.php?url='`; `curl -s 'localhost:8080/proxy.php?url=api/auth' -X POST` returns a backend JSON/error body, not a curl `die()` string.
- REQ-08/INV-1/INV-2: `git grep -nE "db_(pass|user)\s*=\s*'"` over `services/application/modules/Api` returns nothing; an `Api` endpoint that uses the helper (e.g. activity feed) responds without a connection error.
- INV-3: `git grep SERVER_ADDR -- index.php proxy.php` returns nothing.
- INV-4: `git diff --stat` touches only `docker/`, `docker-compose.yml`, `.env.example`, `.gitignore`, `index.php`, `proxy.php`, `services/application/modules/Api/`, `AGENTS.md`, and the already-changed `database.php`.
- Browser: `http://localhost:8080/` redirects to `#/login` and renders the login form; a login attempt reaches the backend (network tab shows a `proxy.php` response).
