FROM php:5.6-apache

# Stretch is end-of-life: point apt at the Debian archive. Its signing keys have
# expired (EXPKEYSIG), so apt cannot verify packages; local dev only.
RUN sed -i -e 's|deb.debian.org|archive.debian.org|g' \
           -e 's|security.debian.org|archive.debian.org|g' \
           -e '/stretch-updates/d' /etc/apt/sources.list \
 && apt-get -o Acquire::Check-Valid-Until=false update \
 && apt-get install -y --no-install-recommends --allow-unauthenticated \
      libpng-dev libjpeg-dev libfreetype6-dev \
 && rm -rf /var/lib/apt/lists/*

RUN docker-php-ext-configure gd --with-jpeg-dir=/usr --with-png-dir=/usr --with-freetype-dir=/usr \
 && docker-php-ext-install mysql mysqli pdo_mysql gd \
 && a2enmod rewrite \
 && sed -i '/<Directory \/var\/www\/>/,/<\/Directory>/ s/AllowOverride None/AllowOverride All/' /etc/apache2/apache2.conf

COPY php.ini /usr/local/etc/php/conf.d/feelo.ini
COPY entrypoint.sh /usr/local/bin/feelo-entrypoint
RUN chmod +x /usr/local/bin/feelo-entrypoint

ENTRYPOINT ["feelo-entrypoint"]
CMD ["apache2-foreground"]
