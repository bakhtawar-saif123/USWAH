# Decisions log
Add a row whenever the team chooses something that would be hard to remember later.

## Git and workflow
| # | Decision | Reason |
|---|---|---|
| G1 | One monorepo (`backend`, `ai-service`, `mobile`, `db`, `docs`) | Shared API contract and migrations change together; one PR can cover a full feature |
| G2 | Short-lived feature branches, PR for every change, reviewer merges with squash. Private repo on GitHub Free cannot protect `main`, so we use local hooks, the `main-guard` workflow and team agreement | Always-working main; readable history |
| G3 | Commit format `type: message (Txxx)` | History can be matched to the work sheet |
| G4 | PR reviewed by a different layer | Everyone learns the whole system |
| G5 | No secrets, models, or dumps in Git | Security and repository size |
| G6 | CI runs on every PR (database checks now; backend, mobile and AI checks switch on when their folders have code) | Catch breakage before merge |

## Database (wave 1)

| # | Decision | Reason |
|---|---|---|
| D1 | PostgreSQL 16 with the pgvector extension, image `pgvector/pgvector:pg16` | One database for app data and vector search |
| D2 | Flyway owns the schema; Hibernate `ddl-auto: validate` | One source of truth; no silent schema drift |
| D3 | Timestamp versions `VYYYYMMDD_HHMM__description.sql` | Two people can add migrations without picking the same number |
| D4 | UUID primary keys (`gen_random_uuid()`), except `issues` (smallint) | IDs in API responses are not guessable; `issues` is fixed reference data |
| D5 | snake_case, plural table names, `<table>_id` foreign keys | Consistent naming |
| D6 | `created_at` and `updated_at` as `timestamptz`, `updated_at` kept by trigger | Auditing and stale-embedding detection |
| D7 | Enums as `varchar` with CHECK constraints, not native enums | Easier to change in later migrations |
| D8 | Every user-owned table uses `ON DELETE CASCADE` from `users` | Account deletion removes all user data (privacy promise) |
| D9 | Embedding size `vector(1024)` for BGE-M3; HNSW index, cosine distance | Change the number before merging if another model is chosen |
| D10 | Approval flag is `content_items.status = 'approved'`; a trigger allows only SCHOLAR users to approve and sends edited items back to `verified` | Authenticity enforced inside the database, not only in code |
| D11 | Approved Quran, hadith, dua items must have Arabic; approved hadith must have a grading | Prevents incomplete religious content from reaching users |
| D12 | Journal text and other sensitive fields are added in wave 2 with encryption | Not needed for wave 1 |
| D13 | Dev seed data is for local use only and is clearly marked SAMPLE | Never mix with pilot or production data |
| D14 | The four traits (Anger, Patience, Stress, Anxiety) are four rows in `issues`. Anxiety was added as issue 4. | The ERD has four traits, but the first version of `issues` combined stress and anxiety into one row. |
| D15 | Items from a published scale are committed to the repo only after the licence is confirmed in writing. DASS-21 is confirmed by the official site's free-copy statement. | Licensed text must not be shared in the repo without permission. |
| D16 | Novaco NAS-PI and 3-FPS items are used under written permission from the rights holder.
| D17 | The question bank from Uswah_Final_Assessment_Questionnaire.pdf (2 safety, 12 screening, 64 root-cause, 24 tie-break) is loaded as migrations `V20261128_1020`-`1060`, one file per trait. Every node stays `status = 'draft'` until a clinician and the scholar approve it. | Not clinically approved or validated. Must not reach real users before written sign-off. |
| D18 | Each trait scores the same number of CORE questions in every sub-topic (`assessment_nodes.is_core`): anger 6 (4 original + 2 Novaco), patience, stress and anxiety 4. Extra items are reserve (`is_core = false`, not scored). The same core items are used in the before and after assessments. | A sub-topic must not win because it has more questions. Keeps before/after comparable. |
| D19 | The Novaco, DASS-21 and 3FPS items live inside their trait's file and are mapped to sub-topics there (`sub_problem_id` on the options). Only items that plausibly fit are mapped. DASS-21 and 3FPS are not core, so they are not part of the sub-topic ranking. 3FPS weights are stored as concern (0-4, higher = less patient); the raw answer is kept in `sort_order`. The DASS depression items sit in the safety file and feed `distress_weight`. | One place per trait, easy to find. Different answer ranges and unequal item counts would break the ranking or bring back size bias. Mapping needs clinician review. |
| D20 | Stage 1 order is set by `next_node_id` (`V20261128_1070`). Root-cause and tie-break nodes have NULL next because the app picks the next ID from the approved bank. SAF-1 becomes `is_root` when the dev sample tree is retired. | Adaptive routing as in Architecture v1.4; the single root slot is used by the dev sample. |
| D21 | Stage 2 sub-topics are compared as a percentage of their maximum: pct = points / (4 x core items answered) x 100 (query 7c in db/scripts/useful_queries.sql). A sub-topic is ranked after at least 3 answered items. No clear root cause if the best is below 37.5%; ask a tie-break if the top two are within 12.5 points.