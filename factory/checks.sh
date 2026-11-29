#!/usr/bin/env bash
# The repo's checks. Exit 0 only when the branch is fit to review.
#
# The gate runs this script from the main checkout with the job's worktree as
# the working directory. Keep it fast, deterministic and non-interactive: no
# watch modes, no prompts, nothing that rewrites files.
#
# TODO(project): mirror your CI here: install dependencies (a fresh worktree has
# none), then lint, format check and tests. For example:
#   uv venv -q && uv pip install -q -r requirements.txt
#   .venv/bin/ruff check . && .venv/bin/ruff format --check .
#   .venv/bin/pytest tests -q
set -euo pipefail

echo "factory/checks.sh: not configured for this repo yet" >&2
exit 1
