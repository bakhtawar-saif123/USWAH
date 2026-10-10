#!/usr/bin/env bash
# Run ONCE after cloning:  bash scripts/setup-git.sh
set -euo pipefail
cd "$(dirname "$0")/.."
git config core.hooksPath .githooks
chmod +x .githooks/* scripts/*.sh db/scripts/*.sh 2>/dev/null || true
git config pull.rebase false
git config push.autoSetupRemote true
echo "Git hooks installed. Pushing to main is blocked; commit messages are checked."
echo "Still to do once: git config user.name \"Your Name\"  and  git config user.email \"you@example.com\""
