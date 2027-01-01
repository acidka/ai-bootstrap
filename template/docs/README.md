# {{PROJECT_NAME}} Documentation

> Short summary of {{PROJECT_NAME}} and its chosen stack.

**Start here:** [01 Product](01-product.md) · [04 Roadmap](04-roadmap.md) · [06 Git workflow](06-git-workflow.md) · [07 Dev environment](07-dev-environment.md) · [GitHub Issues](https://github.com/{{GITHUB_REPO}}/issues)

| # | Document | What's inside |
|---|---|---|
| 01 | [Product](01-product.md) | Vision, audiences, MVP scope, business model, open product questions |
| 02 | [Coding standards](02-coding-standards.md) | Language/framework rules, simplicity, testing, error handling, naming |
| 03 | [Architecture](03-architecture.md) | Stack, components, data model, boundaries, security |
| 04 | [Roadmap](04-roadmap.md) | Phases, goals, exit criteria, Now / Next (live tasks live on GitHub Issues) |
| 05 | [Configuration](05-configuration.md) | Every environment variable and where it is defined |
| 06 | [Git workflow](06-git-workflow.md) | Branches (`main`, `development`), PRs, commits, CI, releases, GitHub Issues |
| 07 | [Dev environment](07-dev-environment.md) | Local setup, `make` commands, quiet tests, troubleshooting |
| 08 | [Deployment](08-deployment.md) | Environments, deploy, rollback, backups, ops checklist |
| – | [Plans](plans/README.md) | Dated implementation plans (`YYYY-MM-DD-<short-name>.md`); history, not updated |
| – | [Research](research/README.md) | Dated sourced research (`YYYY-MM-DD-<topic>.md`) |
| – | [Archive](archive/README.md) | Finished items moved word for word out of living logs |

## Decision log

Newest first. ~~Struck through~~ = superseded. A new decision gets a row here and, if non-trivial, a section in the
relevant doc (`context → options → decision`). When this file passes its line limit, move the oldest rows word for word
to `docs/archive/decisions-<YYYY-MM>.md` ([archive rule](archive/README.md#rule)).

| Date | Decision | Status | Doc |
|---|---|---|---|
| {{DATE}} | Initialized repository from `ai-bootstrap` | Done | [06](06-git-workflow.md) |
