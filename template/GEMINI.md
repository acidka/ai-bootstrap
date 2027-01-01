# GEMINI.md

Antigravity loads this file and [AGENTS.md](AGENTS.md) directly. Follow all shared repository rules in [AGENTS.md](AGENTS.md).

## Workflow: subagents (Antigravity)

Delegate project work through Antigravity subagents (`define_subagent` + `invoke_subagent`). This is the standing
project request to delegate. The main session plans, delegates, integrates and verifies results, keeps the user
informed, and commits (only when asked). It handles small glue work (a one-line fix, a Git command) directly, not
features. If delegation is unavailable, the main session carries out the applicable steps.

| Agent | Model / effort (`invoke_subagent` `Model`) | Write tools | MCP tools | Use for |
|---|---|---|---|---|
| `planner` | `Gemini 4 Neon` / `medium` (`pro`) | yes (plan file only) | no | Detailed implementation plan before any code (`docs/plans/`) |
| `developer` | `Gemini 4 Neon` / `medium` (`pro`) | yes | no | Backend / core features and fixes with tests and docs |
| `frontend` | `Gemini 4 Carbon` / `medium` (`flash`) | yes | optional | UI views, styling, responsive and accessible components |
| `writer` | `Gemini 4 Neon` / `medium` (`pro`) | yes | no | User-facing copy, emails, docs prose, translations |
| `seo` | `Gemini 4 Carbon` / `medium` (`flash`) | yes | optional | URLs, meta tags, canonical/noindex, schema.org, sitemaps |
| `qa` | `Gemini 4 Carbon` / `medium` (`flash`) | yes | optional | Full test suite, lint, coverage, browser/curl verification |
| `reviewer` | `Gemini 4 Neon` / `medium` (`pro`) | no (read-only) | no | Read-only review of the whole task diff before commit |
| `ux-reviewer` | `Gemini 4 Neon` / `medium` (`pro`) | no (read-only) | optional | Read-only UI/UX consistency, responsiveness, and a11y audit |
| `devops` | `Gemini 4 Carbon` / `medium` (`flash`) | yes | no | Docker, Compose, CI/CD, deploy scripts, infrastructure |
| `researcher` | `Gemini 4 Hydrogen` / `medium` (`flash`) | no (read-only) | no | Sourced research on libraries, APIs, prices, competitors, laws |

Each role's full instructions live in `.claude/agents/<role>.md` (shared with Claude Code and Codex). Keep this table,
`CLAUDE.md`, `CODEX.md`, and `.codex/agents/<role>.toml` in sync.

### Registering and invoking roles

- Register each needed role once per conversation with `define_subagent`: set `Name` to the role name, `Description` to
  its purpose, and `EnableWriteTools` / `EnableMCPTools` per the table above (`EnableSubagentTools: false`).
- In `SystemPrompt`, instruct the subagent to read `.claude/agents/<role>.md` and follow everything after its front
  matter; where a role names a Claude-only tool, use the Antigravity equivalent (or fall back to `curl` and note what
  could not be checked visually).
- Pass the tier in parentheses as `Model` (`pro` or `flash`; use `inherit` if the user asks to follow the session model).
  Give the task, plan path, relevant paths/docs, acceptance criteria, and permitted edits. Reuse an active subagent via
  `send_message` when continuing its work.
- Because `reviewer` has `EnableWriteTools: false` (no `run_command`), include `git status` and the task diff (or a
  scratch diff file path) in its prompt so it can review strictly read-only.

### Flow for a feature or non-trivial fix

1. **Research and plan.** Use `researcher` first when external facts are needed. Have `planner` write
   `docs/plans/<YYYY-MM-DD>-<short-name>.md` before any code. Ask the user only open product questions.
2. **Implement.** Delegate to `developer`, `frontend`, `writer`, `seo`, or `devops` (independent parts in parallel).
   Each implementer runs affected tests and `make lint`.
3. **Verify.** Run `qa` once when implementation is complete (`make test-quiet`, `make lint`, acceptance checks). Send
   bugs back to the implementer; rerun only affected checks afterward.
4. **Review.** Run read-only `reviewer` once on the whole task diff. Fix findings in one round with tests; repeat review
   only if fixes materially change security, data model, locking, permissions, or billing.
5. **Report.** Summarize outcome and verification. Commit and push only when asked, following `AGENTS.md`.

Small changes can skip `planner` and `qa`, but code changes still get a `reviewer` pass.
Use `Workspace: "share"` or `"branch"` (or a git worktree) for parallel or isolated work; integrate changes before
running shared-environment checks and before killing an isolated subagent.
