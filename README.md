# USWAH

An adaptive Islamic character-development platform (FYP, FAST-NU Karachi, 2026-27).
Flutter app, Spring Boot API, FastAPI AI service, PostgreSQL with pgvector.

## Repository layout
| Folder | What | Primary owner |
|---|---|---|
| `backend/` | Spring Boot API | B1 (journal, content, aiclient packages: B2) |
| `ai-service/` | FastAPI: retrieval, LLM, validator, classifier | B2 |
| `mobile/` | Flutter app and admin web panel | F |
| `db/` | Flyway migrations, seed data, DB checks | B1 + B2 |
| `docs/` | OpenAPI contract, ERD, decisions | all |

## First thing after cloning
    bash scripts/setup-git.sh      # installs hooks: no pushes to main, commit-message check

## Quick start (database)
    cp .env.example .env
    bash db/scripts/migrate.sh
    bash db/scripts/seed.sh
    bash db/scripts/verify.sh

## Team
| Code | Name | GitHub | Role |
|---|---|---|---|
| B1 | Areeza | @Areeza971 | Backend A: core platform and infrastructure; core database tables |
| B2 | Bakhtawar | @bakhtawar-saif123 | Backend B: AI service and content; content and vector tables |
| F  | Tasbiha | @s-tasbiha-s | Frontend: Flutter app and admin web panel |

## Working rules
See [CONTRIBUTING.md](CONTRIBUTING.md). Decisions are recorded in [docs/DECISIONS.md](docs/DECISIONS.md).
