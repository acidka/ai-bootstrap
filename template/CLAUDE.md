@AGENTS.md

## Workflow: subagents (Claude Code)

Delegate project work through the project subagents in `.claude/agents/`; this is the standing request to spawn them.
The main session plans, delegates, checks results, keeps the user informed, and commits (only when asked). It handles
small glue work (a one-line fix, a git command) directly, not features.

| Agent | Model / effort | Use for |
|---|---|---|
| `planner` | Opus (`claude-opus-5-6`) / high | Detailed implementation plan before any code (`docs/plans/`) |
| `developer` | Opus (`claude-opus-5-5`) / medium | Backend / core features and fixes with tests and docs |
| `frontend` | Sonnet (`claude-sonnet-5-6`) / high | UI views, styling, responsive and accessible components |
| `writer` | Opus (`claude-opus-5-5`) / medium | User-facing copy, emails, docs prose, translations |
| `seo` | Sonnet (`claude-sonnet-5-6`) / medium | URLs, meta tags, canonical/noindex, schema.org, sitemaps |
| `qa` | Sonnet (`claude-sonnet-5-6`) / medium | Full test suite, lint, coverage, browser/curl verification |
| `reviewer` | Opus (`claude-opus-5-6`) / medium | Read-only review of the whole task diff before commit |
| `ux-reviewer` | Sonnet (`claude-sonnet-5-6`) / high | Read-only UI/UX consistency, responsiveness, and a11y audit |
| `devops` | Sonnet (`claude-sonnet-5-6`) / high | Docker, Compose, CI/CD, deploy scripts, infrastructure |
| `researcher` | Sonnet (`claude-sonnet-5-6`) / medium | Sourced research on libraries, APIs, prices, competitors, laws |

The model is set in `model:` of each file in `.claude/agents/`; keep this table, `.claude/agents/*.md`, `CODEX.md`, and `GEMINI.md` in sync.

### Flow for a feature or non-trivial fix

1. **Research & plan:** Use `researcher` first if external facts are needed. `planner` writes `docs/plans/<YYYY-MM-DD>-<short-name>.md`. The main session reviews the plan and asks the user only open product questions.
2. **Implement:** Delegate to `developer` and/or `frontend` (independent parts in parallel), `writer` for user-facing copy, `seo` for public pages, `devops` for infra. Each implementer runs affected tests and `make lint`.
3. **Verify:** Run `qa` once when implementation is complete (full quiet suite, lint, browser/curl checks against acceptance criteria). Send bugs back to the implementer; rerun only affected checks afterward.
4. **Review:** Run read-only `reviewer` once on the whole task diff. Fix findings in one round with tests; repeat review only if the fix materially changes security, data model, locking, permissions, or billing.
5. **Report:** Summarize outcome, verification, and docs updated. Commit and push only when asked.

### Sizing & escalation

- **Trivial / docs-only changes** skip `planner` and `qa` (the implementer's own checks suffice), but code changes still get a `reviewer` pass.
- **First failure:** send back to the same role (continue the agent if editing the same files, or raise effort). **Second failure:** escalate model or recall `planner` if the approach is wrong.
- **Handoffs:** give each agent the task, plan path, relevant doc/file paths, and acceptance criteria — agents start without conversation history. Keep handoff reports concise (`file:line` references + commands run).
- **Worktrees:** use `isolation: "worktree"` for parallel or non-trivial work so the main checkout stays clean on `development`. Integrate before running shared-environment integration/browser tests.
