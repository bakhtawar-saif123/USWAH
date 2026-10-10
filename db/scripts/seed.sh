#!/usr/bin/env bash
# Load DEV sample data (3 users, sample tree, 5 sample content items). Never use on the pilot database.
set -euo pipefail
cd "$(dirname "$0")/../.."
source .env 2>/dev/null || true
docker compose exec -T postgres psql -U "${POSTGRES_USER:-uswah}" -d "${POSTGRES_DB:-uswah}" -v ON_ERROR_STOP=1 < db/seed/dev_seed.sql
echo "Seed loaded. Test logins: user@ / scholar@ / admin@uswah.local  (password Password123!)"
