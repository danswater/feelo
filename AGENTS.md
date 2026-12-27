<!-- Verified 2026-12-27 against 4bbaa6b. -->

# feelo (ngyamba)

Social media-sharing app: an AngularJS 1.3 SPA (`index.php` + `app/`) talking through `proxy.php` to a SocialEngine 4 (Zend, PHP/MySQL) backend in `services/`. Current goal is running it locally under Docker; the old OpenShift deployment (`.openshift/`) is retired. Planning output lives in `_bmad-output/`.

## Policy

- Never commit to `master`; work on a feature branch and merge from there.
- Never commit credentials. Read DB and mail secrets from environment variables (`getenv()`); `services/application/settings/*.sample.php` show the expected shape.
- Edit only the custom backend modules `Api`, `Api2`, and `Wh*` under `services/application/modules/`. Treat every other module, `services/application/libraries/`, `services/externals/`, and `services/vendor/` as SocialEngine/vendor code: do not modify.
- Never hand-edit `components/` (Bower packages, committed); change versions in `bower.json` and re-run Bower instead.
- Do not use or extend `.openshift/`; it belongs to the retired deployment.

## Where things are

- Frontend routes (ui-router states → view templates): `app/router.js`.
- All API calls go through `app/services/BaseServices.js` → `services_url` (`/proxy.php?url=`, set in `index.php`) → `proxy.php` → `BACKEND_URL` (default `http://localhost/services/`).
- Endpoint prefix `api/…` is served by module `Api`; `api-2/…` by `Api2`.
- DB config: `services/application/settings/database.php` (Zend) and `services/application/modules/Api/Library/Db.php` (raw `mysql_*` controllers); both read `DB_*` env vars.
- Exclude `services/`, `components/`, and `app/build/` from code searches unless the task is backend or vendor work; they are ~95% of tracked files.

## Running and verifying

- First run: `cp .env.example .env`, then `docker compose up -d --build`. The app is served at http://localhost:8080/ (PHP 5.6 + Apache, MariaDB 10.3).
- Local login: `admin@example.com` / `password`, seeded on first start.
- Demo content (6 users `maya`, `leo`, `aiko`, `sam`, `nina`, `omar` at `<name>@example.com` / `password`; 18 posts with likes, comments, hashtags) comes from `docker/db/seed-data.sql`, images from `docker/seed/media/` (copied to `services/public/seed/` at web start; the app never writes the tracked files). Edit `docker/seed/gen_seed_data.py` and regenerate the SQL; don't hand-edit it.
- Reseed the DB: `docker compose down -v && docker compose up -d`. `docker/db/init.sh` runs only when the DB volume is empty.
- After editing any JS under `app/` (except `app/router.js`), rebuild with `grunt concat uglify` and commit the regenerated `app/build/yamba.min.js` + `.map`; the page loads the bundle, not the sources.
- Grunt is 0.4.x: needs a global `grunt-cli`. Plain `grunt` runs build then `watch` and never exits; use `grunt concat uglify` for a one-shot build.
- grunt-contrib-uglify 0.8 fails to load on current Node (`Cannot find module '_stream_transform'`). Build in a container: `docker run --rm -v "$PWD":/w -w /w node:16 sh -c 'npm i --no-save --no-package-lock grunt@0.4.5 grunt-cli@1 grunt-contrib-concat@^0.5.1 grunt-contrib-uglify@^0.8.0 && npx grunt concat uglify'`.
- There are no tests; `npm test` only exits with an error. Verify by loading the app in a browser.

## Conventions that differ from defaults

- `app/router.js` is loaded directly by `includes/javascript.php` and is not part of the bundle; edits there need no rebuild.
- Scripts in `assets/custom/javascript/` are auto-loaded by directory scan (`includes/helper/file_scanner.php`); adding a file there includes it on every page.
- View templates are `.php` files under `app/views/`, fetched by ui-router as `templateUrl`.

## Known pitfalls

- `grunt watch` does not watch `app/filters/`; after editing a filter, run `grunt concat uglify` manually.
- `app/utils/app.js` is both bundled and loaded on its own, so it runs twice; keep it free of side effects that break on a second run.
- `services/application/wazzup2day.sql` is truncated (it ends mid-INSERT and has no `engine4_users`); do not import it. The local DB is built from each module's `settings/my.sql`. The top-level `settings/my.sql` is a stale 4.0.0 bundle.
- The custom `Api` code expects columns that no install file defines (production schema drift). Add them to `docker/db/app-schema.sql` when an endpoint fails with `Unknown column`; `services/temporary/log/main.log` shows the SQL error.
- `proxy.php` calls `die()` on any curl failure, so a backend outage surfaces as a non-JSON error string to the SPA.
