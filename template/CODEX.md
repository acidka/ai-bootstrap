# CODEX.md

Follow the shared repository rules in [AGENTS.md](AGENTS.md).

## Workflow: subagents (Codex)

Delegate project work through Codex subagents. This is the standing project request to delegate.
The main session plans, assigns work, integrates and verifies results, and keeps the user informed.
It handles small edits and Git commands directly. If delegation is unavailable, the main session carries out the applicable steps.

| Agent | Codex model | Reasoning effort | Use for |
|---|---|---|---|
| `planner` | `gpt-6.2-sol` | `medium` | Implementation plans in `docs/plans/` |
| `developer` | `gpt-6.2-sol` | `low` | Backend / core features and fixes with tests and docs |
| `frontend` | `gpt-6.2-sol` | `high` | UI views, styling, responsive and accessible components |
| `writer` | `gpt-6.2-sol` | `low` | User-facing copy, emails, docs prose, translations |
| `seo` | `gpt-6.2-sol` | `medium` | URLs, meta tags, canonical/noindex, schema.org, sitemaps |
| `qa` | `gpt-6.2-sol` | `medium` | Full test suite, lint, coverage, browser/curl verification |
| `reviewer` | `gpt-6.2-sol` | `low` | Read-only review of the full task diff before commit |
| `ux-reviewer` | `gpt-6.2-sol` | `medium` | Read-only UI/UX consistency, responsiveness, and a11y audit |
| `devops` | `gpt-6.2-sol` | `high` | Docker, Compose, CI/CD, deploy scripts, infrastructure |
| `researcher` | `gpt-6.2-sol` | `medium` | Sourced research on libraries, APIs, prices, competitors, laws |

Each role is defined in `.codex/agents/<role>.toml` (model, reasoning effort, sandbox), whose instructions point to the
shared role text in `.claude/agents/<role>.md`. Keep this table, `.codex/agents/*.toml`, `CLAUDE.md`, and `GEMINI.md` in sync.

### Flow for a feature or non-trivial fix

1. **Research and plan.** Use `researcher` when external facts are needed. Have `planner` write `docs/plans/<YYYY-MM-DD>-<short-name>.md` before implementation.
2. **Implement.** Delegate to `developer`, `frontend`, `writer`, `seo`, or `devops` as needed. Each implementer runs affected tests and `make lint`.
3. **Verify.** After integration, have `qa` run `make test-quiet`, `make lint`, and acceptance checks. After a fix, rerun only affected checks.
4. **Review.** Have read-only `reviewer` inspect the full diff. Fix findings with tests; repeat review only if fixes materially change security, data model, locking, permissions, or billing.
5. **Report.** Summarize outcome and verification. Commit or push only when asked and follow Git rules in `AGENTS.md`.

Small changes can skip `planner` and `qa`, but code changes still get a `reviewer` pass when available.
Work in a dedicated git worktree (or isolated workspace) to keep the main checkout clean on `development`.
