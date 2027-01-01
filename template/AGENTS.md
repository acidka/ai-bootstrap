# AGENTS.md

Codex loads this file directly. Claude Code imports it through `CLAUDE.md`. Antigravity loads this file and `GEMINI.md` directly.

## Project

**{{PROJECT_NAME}}** (`{{PROJECT_SLUG}}`).
- Product vision and scope: `docs/01-product.md`
- Architecture and stack: `docs/03-architecture.md`
- Roadmap and phases: `docs/04-roadmap.md`
- Live tasks and bugs: GitHub Issues on `{{GITHUB_REPO}}`

Commands run through `Makefile` (see `make help`). Prefer containerized or project-local tooling over global host installs.

## Before changing code, read

- `docs/02-coding-standards.md`: language rules, layers, tests, naming (source of truth)
- `docs/03-architecture.md`: components, data model, boundaries, decisions
- `docs/05-configuration.md`: before adding or changing any environment variable
- `docs/06-git-workflow.md`: before committing, opening a PR, or filing an issue

## Rules

- **Keep ALL docs up to date in the same change.** Work whose docs are out of date is not done. Update relevant files in `docs/`, `README.md`, `CHANGELOG.md`, and the decision log in `docs/README.md` without being asked.
- **Follow coding standards and pass all checks.** `make lint` and `make test-quiet` MUST pass before reporting work as done.
- **Run tests quietly.** Use `make test-quiet` (instead of verbose test runners) so passing tests do not flood agent context windows — show only failures, skips, warnings, and summaries.
- **Test everything you change.** Every new behavior, permission check, error path, and bug fix requires tests (a bug fix starts with a failing regression test). A change without tests is not done.
- **Configuration & secrets.** Never hard-code hosts, secrets, or credentials. Document every new env var in `.env.example` and `docs/05-configuration.md`. Never log secrets, tokens, or raw request bodies.
- **Track bugs and tasks in GitHub Issues**, not inside docs (`docs/06-git-workflow.md`). Read-only agents report bugs to the main session, which files them.
- **Archive, never delete.** When a living log (`docs/04-roadmap.md` or the decision log in `docs/README.md`) exceeds its line limit, move the oldest finished items word for word into `docs/archive/` (`docs/archive/README.md`).
- **Keep it simple.** Prefer the smallest change that fully solves the task; no speculative abstractions. Use `shortcut:` comments instead of vague `TODO`s when intentionally deferring something.
- **Verify external facts.** Facts about laws, third-party APIs, limits, or prices not confirmed by a primary source get `**(verify)**`; never invent them.
- **Client and scratch files never enter git.** Put temporary files, exports, and scratch artifacts in git-ignored `tmp/`.
- **Default user-facing language:** `{{UI_LANG}}`.

## Git

- Branch from `development` using the GitHub Issue number (`feature/<id>-<short-name>`, `fix/<id>-<short-name>`, `docs/<id>-<short-name>`), and open a PR into `development` with `Closes #<id>`.
- `main` is production. Never push directly to `main` or `development`.
- Commit and push only when asked by the user.
- Work in a dedicated git worktree (or isolated subagent workspace) to keep the main checkout clean on `development` and prevent concurrent agents from colliding.

## Tool-specific workflows

- **Claude Code:** see [CLAUDE.md](CLAUDE.md)
- **Codex:** see [CODEX.md](CODEX.md)
- **Antigravity:** see [GEMINI.md](GEMINI.md)
