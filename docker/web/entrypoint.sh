#!/bin/sh
set -e
# SocialEngine writes cache, sessions, logs and uploads here.
for d in temporary/cache temporary/log temporary/package temporary/scaffold temporary/session public public/seed; do
  mkdir -p "/var/www/html/services/$d"
done
# Seed images: copy from the read-only mount, keeping any copy already there.
cp -Rn /seed-media/. /var/www/html/services/public/seed/
chmod -R a+rwX /var/www/html/services/temporary /var/www/html/services/public
exec docker-php-entrypoint "$@"
