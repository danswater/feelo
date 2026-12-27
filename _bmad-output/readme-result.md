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
| Scope: run / build the frontend | README.md:36-50 | in the clean clone: edit `ActivityFeedController.js` title, run the README rebuild command verbatim | "Done, without errors"; bundle + map regenerated; browser title "Yamba \| Activity Feed (README check)" |
| Scope: troubleshooting | README.md:60-64 | `php -m` (no opcache); `proxy.php:50` `die()`; REQ-16 stale-token behaviour | matches live behaviour |
| Scope: pointers | README.md:66-69 | link check | `AGENTS.md`, `docs/screenshot.png` resolve |
| AC: clean checkout shows the feed after a demo login | README.md:7-24 | headless Chromium on the clean-clone stack, admin and maya | `#!/main/activity-feed`, 10 items, 0 page errors, post images load from `/services/public/seed/` |
| AC: frontend steps regenerate the bundle and the change shows | README.md:38-46 | see the frontend row | PASS |
| AC: screenshot renders on GitHub | README.md:5 | `curl` raw.githubusercontent.com `docs/4-readme/docs/screenshot.png`; GitHub API rendered README HTML | 200 `image/png` (97,328 B); rendered README contains `<img src="docs/screenshot.png">` |
| AC: commands and facts match current config | whole README | independent review against docker-compose.yml, .env.example, AGENTS.md and the files they cite | no mismatches |
| Out of scope untouched | — | `git diff --stat 1751436 1c8ee86` | README.md, docs/screenshot.png and this result file only |

- `Ruling: the blank-page item says "reload" first and keeps "clear cookies" as the fallback - the current bundle clears a stale session itself (REQ-16 of spec-local-docker) - cost if wrong: one extra step for someone on an old bundle.`

## Review

- Level: medium, one fresh general-purpose reviewer, two-pass; coverage complete per its `Checked:` list.
- Verdict: no findings. It flagged that `docs/screenshot.png` must be committed with the README; it is.

## Code Review

### 2026-12-27

**Code review complete.** 0 `decision-needed`, 3 `patch`, 0 `defer`, 0 rejected. Level medium, PR #5 (1751436..e0d0f70), focused, cleanroom checkout. Posted as a COMMENT review: https://github.com/danswater/feelo/pull/5#pullrequestreview-6518638986

- [x] [Review][Patch] Template glob `app/views/*.php` matches no files; say `app/views/**/*.php` or "templates under `app/views/`" [README.md:50]
- [x] [Review][Patch] README line refs off by one (frontend 36-50, troubleshooting 60-64, pointers 66-69); diff-stat row omits this result file [_bmad-output/readme-result.md:23]
- [x] [Review][Patch] PR #5 description still says the GitHub screenshot check is pending; e0d0f70 recorded it as passing [PR #5 body]

Fixed after #5 merged, in #6.
