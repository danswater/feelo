# Deferred work

## Deferred from: code review (2026-12-27) of spec-local-docker-result.md

- `app/views/modal/trending.php:42-78` hardcode five `http://yamba.rocks/services/public/whmedia_media/...` image URLs; the trending modal shows broken images locally. Pre-existing static placeholders; line 33 already uses `| ybImagePath`, but as `src="{{…}}"`: use `ng-src` so the browser stops requesting the literal template (a 404 on every page).
- `services/application/modules/Api/Library/PushNotifications.php:7` hardcodes the APNs passphrase. The DB passwords removed on this branch remain in git history before 4bbaa6b. Rotate any that were live.
- `services/application/modules/Api2/Api/Project.php:899-913` deletes any `project_id` without checking that the caller owns it.
- `api-2/project` `method=delete` fails with `Table 'feelo.engine4_whmedia_favcircleitems' doesn't exist` (found while verifying the review fixes). The project row is still deleted. Schema drift: add the table to `docker/db/app-schema.sql` once its columns are inferred from the Whmedia/Api2 code.
