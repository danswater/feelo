# feelo (ngyamba)

feelo is a social media-sharing app. Users post photos with hashtags, then follow, like and comment. The frontend is an AngularJS 1.3 single-page app (`index.php` + `app/`). It talks through `proxy.php` to a SocialEngine 4 backend (Zend Framework, PHP 5.6, MySQL) in `services/`.

![Activity feed with the demo data](docs/screenshot.png)

## Run the app (backend + frontend)

Docker runs the whole app: Apache and PHP 5.6 serve both the SPA and the backend, and MariaDB 10.3 holds the data.

**Requirements:** Docker with Compose v2 (`docker compose`).

```sh
cp .env.example .env          # local settings; .env is git-ignored
docker compose up -d --build  # first start builds the schema and seeds demo data
```

Open http://localhost:8080/ and log in. Every account's password is `password`:

| Account | Email |
|---|---|
| Admin | `admin@example.com` |
| Demo users | `maya`, `leo`, `aiko`, `sam`, `nina`, `omar` at `@example.com` |

The demo data has 18 photo posts with follows, likes, comments and hashtags.

| Task | Command |
|---|---|
| Stop | `docker compose down` |
| Reset the DB to the seed data | `docker compose down -v && docker compose up -d` |
| Backend logs | `services/temporary/log/main.log` |
| Container logs | `docker compose logs -f web` |

The stack serves your working copy, so PHP and template changes show on the next page load.

## Change the frontend

The page loads the bundle `app/build/yamba.min.js`, not the files under `app/`. After you edit JavaScript under `app/`, rebuild the bundle and commit it with its source map:

```sh
docker run --rm -v "$PWD":/w -w /w node:16 sh -c \
  'npm i --no-save --no-package-lock grunt@0.4.5 grunt-cli@1 grunt-contrib-concat@^0.5.1 grunt-contrib-uglify@^0.8.0 && npx grunt concat uglify'
git add app/build/yamba.min.js app/build/yamba.min.js.map
```

Then reload the browser. The build runs in a Node 16 container because the Grunt 0.4 plugins fail on current Node.

Some files don't need a rebuild:
- `app/router.js` is loaded on its own.
- View templates (the `.php` files in the subfolders of `app/views/`) are fetched at runtime.

## Configuration

`.env` (copied from `.env.example`) sets:
- the database connection (`DB_HOST`, `DB_PORT`, `DB_NAME`, `DB_USER`, `DB_PASSWORD`);
- `BACKEND_URL`, where `proxy.php` forwards API calls.

The backend reads all of these from environment variables, so no credentials live in the repo. Keep `DB_PORT=3306`: it is the database container's internal port.

## Troubleshooting

- **The page is blank or stuck after a DB reset:** your browser still holds a token from the old database. Reload the page: the app clears the stale session and shows the login page. If it doesn't, clear the cookies for `localhost:8080`.
- **The app isn't reachable from another device:** that's intended. Port 8080 is published on `127.0.0.1` only, because the seeded logins are public.
- **An API call returns an error string, not JSON:** `proxy.php` stops on any backend connection failure. Check that both containers are up (`docker compose ps`) and read `services/temporary/log/main.log`.

## More

- [`AGENTS.md`](AGENTS.md): repo policy, code layout, conventions and known pitfalls.
- `docker/`: the web image, schema and seed scripts. Regenerate the demo data with `docker/seed/gen_seed_data.py`; don't edit `docker/db/seed-data.sql` by hand.
