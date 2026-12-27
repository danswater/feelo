---
title: "README with a screenshot and how to run the frontend and backend"
ticket: ""
source: "https://github.com/danswater/feelo/issues/4"
issue: "https://github.com/danswater/feelo/issues/4"
status: built
interactive: true
review: "medium"
baseline_revision: "1751436f7ab94deef88ea73fe7f625f2e2962a7a"
---

# Result: README with a screenshot and how to run the frontend and backend

Changed: `README.md` (rewritten from a title-only file), `docs/screenshot.png` (new, 1280×800 activity feed as maya).

## Verification & AC Proof

| ID | Implementation (file:line) | Executed Test / Command | Observed Result |
|---|---|---|---|
| Scope: what it is | README.md:1-3 | read against AGENTS.md | matches the stack description |
| Scope: screenshot | README.md:5, docs/screenshot.png | headless Chromium capture from the running app | feed with demo posts, tags, avatars, likes |
| Scope: run the backend | README.md:7-34 | clean clone; `cp .env.example .env`; `docker compose up -d --build` | db healthy, web up on `127.0.0.1:8080` |
| Scope: run / build the frontend | README.md:36-51 | in the clean clone: edit `ActivityFeedController.js` title, run the README rebuild command verbatim | "Done, without errors"; bundle + map regenerated; browser title "Yamba \| Activity Feed (README check)" |
| Scope: troubleshooting | README.md:61-65 | `php -m` (no opcache); `proxy.php:50` `die()`; REQ-16 stale-token behaviour | matches live behaviour |
| Scope: pointers | README.md:67-70 | link check | `AGENTS.md`, `docs/screenshot.png` resolve |
| AC: clean checkout shows the feed after a demo login | README.md:7-24 | headless Chromium on the clean-clone stack, admin and maya | `#!/main/activity-feed`, 10 items, 0 page errors, post images load from `/services/public/seed/` |
| AC: frontend steps regenerate the bundle and the change shows | README.md:38-46 | see the frontend row | PASS |
| AC: screenshot renders on GitHub | README.md:5 | `curl` raw.githubusercontent.com `docs/4-readme/docs/screenshot.png`; GitHub API rendered README HTML | 200 `image/png` (97,328 B); rendered README contains `<img src="docs/screenshot.png">` |
| AC: commands and facts match current config | whole README | independent review against docker-compose.yml, .env.example, AGENTS.md and the files they cite | no mismatches |
| Out of scope untouched | — | `git diff --stat 1751436` | README.md + docs/screenshot.png only |

- `Ruling: the blank-page item says "reload" first and keeps "clear cookies" as the fallback - the current bundle clears a stale session itself (REQ-16 of spec-local-docker) - cost if wrong: one extra step for someone on an old bundle.`

## Review

- Level: medium, one fresh general-purpose reviewer, two-pass; coverage complete per its `Checked:` list.
- Verdict: no findings. It flagged that `docs/screenshot.png` must be committed with the README; it is.
