#!/usr/bin/env bash
# The repo's checks. Exit 0 only when the branch is fit to review.
#
# The gate runs this script from the main checkout with the job's worktree as
# the working directory. Keep it fast, deterministic and non-interactive: no
# watch modes, no prompts, nothing that rewrites files.
#
# Mirrors .github/workflows/lint.yml and tests.yml. The tests need a local
# Postgres whose user may create databases (defaults: localhost:5432, $USER).
set -euo pipefail

export PGHOST="${PGHOST:-localhost}" PGPORT="${PGPORT:-5432}" PGUSER="${PGUSER:-$USER}"
export PGOPTIONS="-c search_path=rdb,dq"

# A fresh worktree has no virtualenv.
[ -x .venv/bin/python ] || uv venv -q --python 3.12
uv pip install -q -r requirements.txt -r requirements-dev.txt

.venv/bin/ruff check .
.venv/bin/ruff format --check .
bunx @biomejs/biome@2.6.9 check assets

.venv/bin/pytest tests -q
