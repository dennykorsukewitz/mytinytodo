#!/bin/bash
set -e
cd /app

if [ ! -f src/config.php ]; then
    cp src/docker-config.php src/config.php
fi

mkdir -p src/db
# SQLite file is created by setup.php; ensure directory is writable for Apache
chown -R www-data:www-data src/db

if [ ! -f src/includes/vendor/autoload.php ]; then
    composer install --no-dev --no-interaction --optimize-autoloader
fi

exec "$@"
