# How we work in Git

## 1. Branches
- `main` is always working. Nobody pushes to it directly; everything arrives through a pull request.
- Branch from `main`, name it `type/owner-short-name`:
  `feature/b1-assessment-engine`, `fix/f-login-crash`, `db/b2-content-migration`, `docs/all-srs`.
- Keep branches short (1 to 5 days). Merge `main` into your branch every day you work on it.

## 2. Commits
Small, frequent, one idea each. Format: `type: what changed` (present tense, under 72 characters).
Types: `feat`, `fix`, `db`, `test`, `docs`, `refactor`, `chore`.
Examples: `feat: add assessment next-question endpoint`, `db: add content_items migration`, `fix: reject out-of-order step completion`.
Reference the task: `feat: add auth API (T025)`.

## 3. Pull requests
- One feature or fix per PR, ideally under 400 changed lines.
- Fill in the PR template. Link the task ID from the work sheet.
- Reviewer is someone from a **different layer** (see CODEOWNERS). Review within 24 hours.
- CI must be green. Merge with **Squash and merge**, then delete the branch.
- **The reviewer merges, not the author.** After approving and seeing green checks, the reviewer clicks Squash and merge.

## 4. Things you must never do
- Push to `main`, or force-push (`--force`) a shared branch.
- Commit secrets: API keys, passwords, `.env`, keystores. If one slips in, tell the team and **rotate the key at once** (deleting the commit is not enough).
- Edit a merged migration. Add a new one.
- Commit build output, model files, or database dumps (see `.gitignore`).

## 5. Database migrations
`db/migrations/VYYYYMMDD_HHMM__what_it_does.sql`. One migration per PR. Pull `main` first, run `bash db/scripts/migrate.sh`, then `bash db/scripts/verify.sh` before pushing.

## 6. API contract
`docs/openapi.yaml` is edited by B1. Changing a field name or type needs a message to the frontend person and the file updated in the same PR as the code.

## 7. Tags
Tag each Friday demo: `git tag demo-2027-01-29 && git push --tags`. Tag milestones: `v0.1-mid-eval`, `v0.9-feature-freeze`, `v1.0-final`.

## 8. Daily routine
    git switch main && git pull
    git switch your-branch && git merge main     # resolve conflicts now, while they are small
    ...work, commit often...
    git push -u origin your-branch               # first push; later just git push

## 9. Our plan cannot protect `main`, so we protect it ourselves
We use a private repo on GitHub Free, which has no branch protection. These habits replace it:
1. After cloning, everyone runs `bash scripts/setup-git.sh`. It installs two local hooks: one blocks pushes to `main`, one checks commit message format.
2. Every change goes through a PR. The **reviewer** merges it, only when approved and CI is green.
3. The `main-guard` workflow turns red if a commit reaches `main` without a PR. If that happens, revert it the same day and tell the team.
4. Repo settings (done once by the owner): squash merge only, auto-delete merged branches, teammates have **Write** (not Admin) access.
5. The hooks only protect your own machine. They can be bypassed, so they are a seat belt, not a lock. The agreement is what really protects `main`.
6. GitHub Actions gives 2,000 free minutes per month on a private repo. Our workflows only run when relevant folders change; check **Settings > Billing** now and then.
