#!/usr/bin/env bash
# Run the wave-1 checks. Each line should say PASS; the script rolls back so it leaves no data.
set -euo pipefail
cd "$(dirname "$0")/../.."
source .env 2>/dev/null || true
docker compose exec -T postgres psql -U "${POSTGRES_USER:-uswah}" -d "${POSTGRES_DB:-uswah}" -v ON_ERROR_STOP=1 < db/tests/verify_wave1.sql 2>&1 | grep -E "PASS|FAIL|ERROR"
