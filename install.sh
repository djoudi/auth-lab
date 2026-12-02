#!/usr/bin/env bash
set -euo pipefail
ROOT=$(cd -- "$(dirname -- "$0")" && pwd)
TARGET=${1:-gestock-auth}
command -v composer >/dev/null || { echo 'Composer requis'; exit 1; }
[[ ! -e "$TARGET" ]] || { echo 'Destination déjà existante'; exit 1; }
composer create-project laravel/laravel "$TARGET" '^13.0'
cp -R "$ROOT/overlay/." "$TARGET/"
cd "$TARGET"
php artisan optimize:clear
php artisan route:list
echo 'Configurer .env puis php artisan migrate et php artisan serve'
