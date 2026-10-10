# USWAH database, wave 1 (tasks T015 and T016)

Everything here has been run and checked against PostgreSQL 16 with pgvector.
Outcome: the first 12 tables exist, load with one command, and 7 automatic checks pass.

## What is in this folder

| Path | What it is | Owner |
|---|---|---|
| `docker-compose.yml`, `.env.example` | Local Postgres (with pgvector) and a Flyway runner | B2 sets up, both use |
| `db/migrations/V20261102_0900__...` | Extensions and the `updated_at` helper | B2 |
| `db/migrations/V20261102_0910__...` | `users`, `refresh_tokens` | B1 |
| `db/migrations/V20261102_0920__...` | `issues`, `sub_problems` (shared; agree changes together) | B1 + B2 |
| `db/migrations/V20261102_0930__...` | Assessment tree, assessments, answers, scores | B1 |
| `db/migrations/V20261102_0940__...` | `content_items`, vector index, approval guard | B2 |
| `db/seed/dev_seed.sql` | DEV sample data: 3 users, sample tree, 5 SAMPLE content items | both |
| `db/tests/verify_wave1.sql` | 7 checks that prove the rules hold | both |
| `db/scripts/*.sh` | `migrate`, `seed`, `verify`, `reset` | both |
| `db/scripts/useful_queries.sql` | Queries you will need next (next question, scoring, retrieval) | both |
| `backend-config/application-dev.yml` | Spring Boot + Flyway settings for B1 | B1 |
| `DECISIONS_wave1.md` | 13 decisions to paste into `docs/DECISIONS.md` | both |

## Step by step

### Step 1: Put the files in the repo (10 minutes)
Copy `docker-compose.yml`, `.env.example`, `.gitignore` to the repo root and the `db/` folder next to your `backend/`, `ai-service/`, `mobile/` folders. Copy `.env.example` to `.env`.
Windows: run the `.sh` scripts from Git Bash or WSL, or run the commands inside them by hand.

### Step 2: Start the database (5 minutes)
    docker compose up -d postgres
    docker compose ps          # postgres should say "healthy"

### Step 3: Apply the migrations
    bash db/scripts/migrate.sh
Expected: Flyway lists 5 migrations as `Success`. Run it again: it reports "Schema is up to date". That is normal and proves it is safe to repeat.

### Step 4: Load the dev seed
    bash db/scripts/seed.sh

### Step 5: Run the checks
    bash db/scripts/verify.sh
Expected (7 lines, all `PASS`): structure, users, decision tree, assessment integrity, content approval, vector search, cascade delete. If any line says FAIL or ERROR, stop and fix it before merging.

### Step 6: Look at it with your own eyes
Connect DBeaver, pgAdmin or `docker compose exec postgres psql -U uswah -d uswah` and run `db/scripts/useful_queries.sql`.
Check the tables list, open `assessment_options`, and try to break a rule (for example insert a user with role `HACKER`). Seeing the database refuse is the best way to understand the constraints.

### Step 7: Review each other's files (about 1 hour)
B1 reviews the content migration, B2 reviews the users and assessment migrations. Use this checklist:
- Does every column come from a screen or API in the proposal? Is anything stored twice?
- Does every user-owned table cascade on user deletion?
- Are all foreign keys and the search filters indexed (`user_id`, `issue_id`, `status`)?
- Can a user ever receive an item that is not approved? (They should not.)
- Is the vector size right for the embedding model you will use?
- Do the migrations use only `CREATE`, never edit an older file?

### Step 8: Merge
Branch `feature/db-wave1`, open a pull request, get one review from the other backend member, merge to `main`. Tick T015 and T016 in the work sheet and set the hand-off "Wave-1 migrations merged" to Yes. Tell F that the schema is frozen, so the API field names can be agreed.
Then add D1 to D13 from `DECISIONS_wave1.md` to `docs/DECISIONS.md`.

### Step 9: Connect Spring Boot (B1)
Copy `backend-config/application-dev.yml`. Add `flyway-core` and `flyway-database-postgresql` to the pom. Start the app: it should say "Schema is up to date" and Hibernate validation should pass. Create the JPA entities for `users`, `issues`, `assessment_*`. Do not map `embedding`.

## Rules for all later migrations
1. Never edit a migration that has been merged. Fix forward with a new file.
2. One migration file per pull request; name it `VYYYYMMDD_HHMM__what_it_does.sql`.
3. Pull `main` before creating a migration, and run `migrate.sh` before pushing.
4. Every new user-owned table gets `user_id ... ON DELETE CASCADE`.
5. Never put real user data, or real passwords, in a seed file.
6. Sample content must stay marked SAMPLE. Real Quran and hadith text enters only through the ingestion scripts (T021), with source IDs.

## How the main rules work (explain these in the defense)
- **Dynamic questions:** `assessment_options.next_node_id` points to the next question, or is empty when the assessment ends. Changing the question flow means changing rows, not code.
- **Answer must match question:** a composite foreign key `(option_id, node_id)` makes the database reject an answer to a different question.
- **Resume after closing the app:** `assessments.current_node_id` remembers the position; a partial unique index allows only one open assessment per user.
- **Before/after chart:** `assessment_scores` stores the final score per issue for each assessment; comparing the `initial` and `reassess` rows gives the chart.
- **Authenticity:** the trigger in the content migration means only a SCHOLAR can approve, edited text goes back to review, and Quran, hadith and dua items cannot be approved without Arabic (and hadith without a grading).
- **Retrieval filter:** `WHERE status = 'approved' AND issue_id = ?` is backed by a partial index; the vector index only orders what passes the filter.

## Common problems
| Problem | Cause and fix |
|---|---|
| `extension "vector" is not available` | You are using plain `postgres`. Use the `pgvector/pgvector:pg16` image, or on a managed host enable the extension in the dashboard. |
| `Validate failed: Migration checksum mismatch` | Someone edited a merged migration. Revert the edit and add a new file. In local dev only, run `reset.sh`. |
| `Detected resolved migration not applied` | A teammate's older-timestamp migration arrived after yours. Enable `out-of-order` (already on in dev) and run migrate again. |
| `port 5432 is already allocated` | Another Postgres is running. Stop it, or change the left side of `"5432:5432"` and the Spring URL. |
| `different vector dimensions` | The embedding model's size does not match `vector(1024)`. Decide the model first, then add a new migration (never edit the merged one). |
| `permission denied to create extension` | The database user is not a superuser. Use the Docker image, or ask the host to enable pgvector. |
| Flyway cannot connect | Use `docker compose --profile tools run --rm flyway`, which uses the right network; do not use `localhost` inside the container. |

## What this does NOT include (comes later)
- Wave 2 (T082, T083): journeys, scenarios, journal entries with encrypted fields, `validation_log`.
- Wave 3 (T084): admin audit log, analytics views.
- Real sub-problem taxonomy and real assessment questions (T007, T024) and real corpus ingestion (T021).
- Index tuning, backup and restore tests (T085).
