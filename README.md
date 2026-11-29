# Factory

A Claude Code software factory: `/factory run` builds every open GitHub issue
labeled `factory` through intake → spec → build → gate → review → approve, one
PR per issue. See `.claude/skills/factory/SKILL.md`.

## Install into a repo

1. Copy `.claude/agents/`, `.claude/skills/factory/` and `factory/` into the repo root.
2. Fill in every `TODO(project):` (`grep -rn 'TODO(project)' .claude factory`):
   - `factory/checks.sh`: the repo's lint and tests (the gate runs it).
   - `intake.md`: what the project is.
   - `builder.md`, `reviewer-ux.md`, `reviewer-ui.md`: the skill that starts a
     private copy of the app and a browser.
   - `reviewer-ui.md`: where styling lives.
   - `reviewer-security.md`: the hot spots.
3. Check `factory/config.json` (base branch, labels, routing, `auto_merge`).
4. Add to `.gitignore`:
   ```
   /factory/jobs/
   /.worktrees/
   ```
5. Create the labels `factory`, `factory:needs-info` and `factory:needs-human` on GitHub.
6. Add to the repo's `CLAUDE.md`:

   ```markdown
   ## Software factory

   `/factory run` builds every open GitHub issue labeled `factory` through
   intake → spec → build → gate → review → approve, one PR per issue. State is in
   `factory/jobs/` (gitignored); `factory/bin/job` is its only writer. Checks:
   `factory/checks.sh`. Dashboard: `/factory dashboard` (`/factory run` runs it)
   serves http://localhost:8000/dashboard.html and opens it.

   Each job works in its own git worktree, a full checkout of the repo at
   `.worktrees/<job-id>` (gitignored). A tool run from the repo root that doesn't
   read `.gitignore` sees those copies too; exclude `.worktrees/` in its config.
   ```

## Commands

```
/factory run          drain the queue
/factory run <n>      run one issue now
/factory dashboard    start the dashboard and open it
/factory <anything>   ask about jobs, give feedback, file a feature
```

## License

MIT, see [LICENSE](LICENSE).
