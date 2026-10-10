#!/usr/bin/env bash
# Apply all pending migrations. Safe to run any number of times.
set -euo pipefail
cd "$(dirname "$0")/../.."
docker compose up -d postgres
docker compose --profile tools run --rm flyway migrate
docker compose --profile tools run --rm flyway info
