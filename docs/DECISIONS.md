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
| G7 | One migration per PR. Docs-only changes go in their own PR. | CI checks one database change at a time; easy to review and to revert |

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
| D16 | Novaco NAS-PI and 3-FPS items are used under written permission from the rights holder. TODO: add grantor name, date, and whether the permission covers a public repo. | Licensed text must not be shared without permission. Until the TODO is filled in, treat the permission as unconfirmed. |
| D17 | The question bank from Uswah_Final_Assessment_Questionnaire.pdf (2 safety, 12 screening, 64 root-cause, 24 tie-break) is loaded as migrations `V20261128_1000`-`1080`, one file per trait. Screening was later widened to 7 per trait (D22) in `V20261205_1010`-`1060`. Every node stays `status = 'draft'` until a clinician and the scholar approve it. | Not clinically approved or validated. Must not reach real users before written sign-off. |
| D18 | Each trait scores the same number of CORE questions in every sub-topic (`assessment_nodes.is_core`): anger 6 (4 original + 2 Novaco), patience, stress and anxiety 4. Extra items are reserve (`is_core = false`, not scored). The same core items are used in the before and after assessments. | A sub-topic must not win because it has more questions. Keeps before/after comparable. |
| D19 | The Novaco, DASS-21 and 3FPS items live inside their trait's file and are mapped to sub-topics there (`sub_problem_id` on the options). Only items that plausibly fit are mapped. DASS-21 and 3FPS are not core, so they are not part of the sub-topic ranking. 3FPS weights are stored as concern (0-4, higher = less patient); the raw answer is kept in `sort_order`. The DASS depression items sit in the safety file and feed `distress_weight`. | One place per trait, easy to find. Different answer ranges and unequal item counts would break the ranking or bring back size bias. Mapping needs clinician review. |
| D20 | Stage 1 order is set by `next_node_id` (`V20261128_1070`). Root-cause and tie-break nodes have NULL next because the app picks the next ID from the approved bank. SAF-1 becomes `is_root` when the dev sample tree is retired. | Adaptive routing as in Architecture v1.4; the single root slot is used by the dev sample. |
| D21 | Stage 2 sub-topics are compared as a percentage of their maximum: pct = points / (4 x core items answered) x 100 (query 7c in db/scripts/useful_queries.sql). A sub-topic is ranked after at least 3 answered items. No clear root cause if the best is below 37.5%; ask a tie-break if the top two are within 12.5 points. | A sub-topic with more items must not win just by having more. Thresholds are proposals for the clinician and pilot to calibrate. |
| D22 | Screening has 7 scenarios per trait (28 in total), each rated 0-4: anger `AN-G1`-`G7`, impatience `IM-G1`-`G7`, stress `ST-G1`-`G7`, anxiety `AX-G1`-`G7` (`V20261205_1010`-`1040`). All are team-written DRAFT items. | Three items per trait was too few for a stable main-trait result. The same count per trait means no trait wins by having more items. |
| D23 | Fixed opening order (`V20261205_1050`): SAF-1, SAF-2, the 7 DASS depression items, then the 28 screening items in rounds (anger, impatience, stress, anxiety, repeated 7 times). The last screening item has no next node; the app picks the deep-dive question after it. Safety, DASS and follow-up nodes are `is_core = false`. | Safety comes first. Rounds stop the person answering one trait in a long block. Only scored scenarios count toward the ranking. |
| D24 | Each sub-topic has Bloom-style follow-ups: U1 (understand), A1 and A2 (apply), E1 (evaluate), e.g. `FU-AN-FC-U1`. They are unscored: weight 0, no issue, no sub-topic. Only A1 options carry a `content_tag`. | Follow-ups gather detail for choosing content, not for ranking, so they must never change the sub-topic result. |
| D25 | Problem tags use the format `<sub_problem code>:<problem>`, e.g. `family_conflicts:sibling_comparison`. `content_problem_tags` stores them per content item, and a trigger rejects a tag that does not belong to its sub-topic. Content is chosen per sub-topic; the tag only ranks items inside it. A seen-items table records what each user was already shown. | Stops a tag from pulling content from the wrong sub-topic, and avoids repeating the same item (`V20261205_1060`). |
| D26 | AI service jobs are limited. Scoring, trait choice and sub-topic ranking are rules only. The model may only pick the next question id from a list the backend sends. If it is off, fails or picks anything else, a fixed rule is used (the sub-topic with the fewest answers first). The model never writes or changes a question. The model runs locally (Ollama, temperature 0), so nothing leaves the machine. | Results must be explainable and reproducible, and a model failure must never block the user. |
| D27 | Deep-dive question order is seeded: candidates are sorted by SHA-256 of `<seed>\|<code>`, and the seed is the assessment id. The backend can repeat the same calculation. With no seed, the order is by code. | A person who reopens an assessment sees the same sequence, and tests are repeatable. |
| D28 | Early stop in stage 2 is allowed only when the leader cannot be caught: its lowest possible final score beats every other sub-topic's highest possible score by more than the tie margin (12.5), it has at least 3 answers, and it is above the 37.5% no-clear-root-cause line. | The shortened assessment must give the same focus as the full one, with no tie-break needed. |
| D29 | Stage 1 flags a trait at 5/12 (about 42%) of its maximum. If the top two traits are within 10 percentage points, both continue; an optional free-text hint (confidence 0.7 or more) may only decide which of the pair goes first. Thresholds are in `ai-service/app/adaptive/rules.py`. | A close result should not be forced to one trait. Thresholds are proposals for the clinician and pilot to calibrate (see open item on 7 items per trait). |
| D30 | Optional free text: at most 500 characters. A safety phrase screen runs before any model sees the text, and if it fires the model is never called. The model labels the text from a fixed list or says `unclear`. A label with confidence 0.7 or more adds 12.5 points to that sub-topic's percentage. The AI service does not store or log the text. | The text is sensitive; the model can only nudge a result, never decide it. |
| D31 | Stage 3 ranks only sub-topics with at least 3 answers. If the top two are within 12.5 points, one tie-break pair is asked (answer 0-4: A much more, A a little, about the same, B a little, B much more). If the user says the confirmed sub-topic is wrong, the next one in the ranking is offered. When none is left, the result is exhausted. The confirmation sentence is fixed text. | Keeps the final step predictable and prevents the AI from wording a diagnosis. |
| D32 | The two safety questions use a 0-3 scale (Not at all / Several days / More than half the days / Nearly every day). Any answer above 0 must stop the flow and show support guidance (the backend checks `distress_weight`). Helpline details for Pakistan and the full protocol are DRAFT until a clinician approves them. | Gives a simple rule to build now; the clinician can still change it. |

## Open decisions (not decided yet; replace with a numbered row when decided)
| # | Question | Notes |
|---|---|---|
| O1 | Safety stop rule: is any answer above 0 on SAF-1 or SAF-2 enough to stop, or only 2 and 3? Are 2 questions enough? | D32 is the working rule. Needs clinician and scholar sign-off. |
| O2 | DASS depression items: they carry `distress_weight` 0-3 in the data (`V20261128_1020`), so they can feed the safety rule. Should they stop the flow, and at what total? | Nothing reads `distress_weight` yet (no backend code). Scholar to confirm the risk rule. |
| O3 | Length: 37 questions come before the deep dive (2 safety, 7 DASS, 28 screening). Keep, or cut? | Affects drop-off. Decide with the pilot. |
| O4 | Stage 1 numbers were set for 3 items per trait (12 points). With 7 per trait, are the 5/12 flag and the 10-point close margin still right? | Docstrings and request comments in the AI service still say 3 per trait and 12 scenarios. Update them with the decision. |
| O5 | Follow-up routing: which U1 answer leads to A1 or A2, and which A2 options get problem tags. | Not written anywhere yet. |
| O6 | Dev sample tree: retire `ROOT` and set `SAF-1` as `is_root` (D20). | Own PR, one migration. |
| O7 | Written permission for Novaco and 3-FPS: grantor, date, and whether it covers a public repo (D16). | Only the team can fill this in. |
