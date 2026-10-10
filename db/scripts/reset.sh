#!/usr/bin/env bash
# DESTROYS the local database (all data) and rebuilds it: migrate + seed + verify.
set -euo pipefail
cd "$(dirname "$0")/../.."
read -p "This deletes the LOCAL database volume. Type yes to continue: " ans
[ "$ans" = "yes" ] || exit 1
docker compose down -v
docker compose up -d postgres
bash db/scripts/migrate.sh
bash db/scripts/seed.sh
bash db/scripts/verify.sh
