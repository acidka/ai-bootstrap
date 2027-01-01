<div align="center">

# ⚡ ai-bootstrap

**Start AI-native projects in 10 seconds — ready for Claude Code, Codex, Antigravity, and Cursor.**

A battle-tested project bootstrapper with shared multi-agent rules, specialized subagent roles, living documentation, quiet test workflows, and Git/CI guardrails.

<p>
  <img src="https://img.shields.io/badge/Claude_Code-ready-D97757?style=for-the-badge&logo=anthropic&logoColor=white" alt="Claude Code Ready" />
  <img src="https://img.shields.io/badge/Codex-ready-10A37F?style=for-the-badge&logo=openai&logoColor=white" alt="Codex Ready" />
  <img src="https://img.shields.io/badge/Antigravity-ready-4285F4?style=for-the-badge&logo=google&logoColor=white" alt="Antigravity Ready" />
  <img src="https://img.shields.io/badge/Cursor-ready-111827?style=for-the-badge" alt="Cursor Ready" />
  <img src="https://img.shields.io/badge/dependencies-zero-22C55E?style=for-the-badge" alt="Zero Dependencies" />
</p>

[Quick Start](#-quick-start) · [How It Works](#-how-it-works) · [Profiles](#-profiles) · [What's Inside](#-whats-inside) · [Day-0 Prompt](#-day-0-ai-kickoff-prompt)

</div>

---

## ✨ Why `ai-bootstrap`?

Starting a new repo with AI coding agents usually means copying the same rules, re-explaining your Git flow, fixing verbose test output that floods context windows, and watching docs drift out of date.

`ai-bootstrap` gives every new project a **production-grade AI operating system** from commit #1:

| | Pillar | What it solves |
|---|---|---|
| 🧠 | **Single Source of Truth** | One `AGENTS.md` + shared `.claude/agents/*.md` roles reused by Claude Code, Codex, Antigravity, and Cursor — zero rule drift across tools. |
| 🤝 | **Structured Subagent Pipeline** | `planner` → parallel implementers → `qa` → read-only `reviewer`. Right-sized for trivial fixes, strict for features. |
| 📚 | **Living Docs & Decision Log** | Numbered `docs/` (`01`–`08`), newest-first decision log, dated `plans/` and `research/`, plus an *"archive, never delete"* rule with line limits. |
| 🤫 | **Context-Friendly DX** | Standardized `make test-quiet` & `make lint` targets print only failures, warnings, and summaries so passing tests never burn tokens. |
| 🛡️ | **Built-In Guardrails** | Pre-commit hook blocks accidental `.env` / `tmp/` commits and runs staged lint; worktree-first Git flow keeps `development` and `main` clean. |
| 🪶 | **Zero Dependencies** | Pure POSIX/Bash generator (`./bootstrap.sh`). No Node, Python, or global CLI required. |

---

## 🧭 How It Works

### 1. Multi-Agent Architecture (One Set of Rules, Four Tools)

```mermaid
flowchart LR
    A["AGENTS.md<br/>(Shared Repo Rules)"] --> C["CLAUDE.md<br/>(Claude Code)"]
    A --> X["CODEX.md<br/>(Codex CLI)"]
    A --> G["GEMINI.md<br/>(Antigravity)"]
    A --> R[".cursor/rules/<br/>(Cursor)"]

    S[".claude/agents/*.md<br/>(Shared Role Specs)"] --> C
    S --> T[".codex/agents/*.toml"] --> X
    S --> G
```

### 2. Feature Delivery Pipeline

```mermaid
flowchart LR
    U["Task / Issue"] --> P["1. planner<br/>docs/plans/"]
    P --> I["2. Implementers<br/>developer · frontend · writer · seo · devops"]
    I --> Q["3. qa<br/>make lint + test-quiet"]
    Q --> V["4. reviewer<br/>Read-only diff audit"]
    V --> D["5. Report & PR<br/>Closes #id"]
```

> **Smart sizing:** One-line and docs-only changes skip `planner` and `qa`, while code changes still get a final read-only `reviewer` pass.

---

## 🚀 Quick Start

### Clone once

```sh
git clone https://github.com/acidka/ai-bootstrap.git
cd ai-bootstrap
```

### Interactive mode

```sh
./bootstrap.sh /path/to/my-new-project
```

### One-liner (non-interactive)

```sh
./bootstrap.sh /path/to/acme-app \
  --name "Acme App" \
  --slug acme-app \
  --profile web \
  --repo acidka/acme-app \
  --lang en \
  --git
```

<details>
<summary><strong>Preview output</strong></summary>

```text
Bootstrapped "Acme App" (web) at /path/to/acme-app
Roles: planner developer frontend writer seo qa reviewer ux-reviewer devops researcher
Git: initialized (branches: main, development; hooks: .githooks)

Next step: open /path/to/acme-app in your AI agent and fill in docs/01-product.md and docs/03-architecture.md.
```

</details>

### CLI Options

| Flag | Description | Default |
|---|---|---|
| `--name <name>` | Human-readable project name | Directory basename |
| `--slug <slug>` | Lowercase slug for packages/paths | Normalized basename |
| `--profile <name>` | Role & scaffolding preset: `web` \| `cli` \| `minimal` \| `research` | `web` |
| `--repo <owner/repo>` | GitHub repository (`owner/name`) | `owner/<slug>` |
| `--lang <code>` | Default user-facing language (`en`, `uk`, …) | `en` |
| `--git` / `--no-git` | Initialize Git with `main` + `development` branches & `.githooks` | Prompted / `no` |
| `--force` | Allow writing into a non-empty target directory | Off |

---

## 🎭 Profiles

`bootstrap.sh` automatically prunes unused role files from `.claude/agents/`, `.codex/agents/`, and the dispatch tables in `CLAUDE.md`, `CODEX.md`, and `GEMINI.md` so every repo stays lean.

| Role | Access | `web` | `cli` | `minimal` | `research` |
|---|---|:---:|:---:|:---:|:---:|
| `planner` | Plan file only | ✅ | ✅ | ✅ | ✅ |
| `developer` | Read / Write | ✅ | ✅ | ✅ | — |
| `qa` | Read / Write | ✅ | ✅ | ✅ | — |
| `reviewer` | **Read-only** | ✅ | ✅ | ✅ | — |
| `devops` | Read / Write | ✅ | ✅ | — | — |
| `researcher` | **Read-only** | ✅ | ✅ | — | ✅ |
| `writer` | Read / Write | ✅ | — | — | ✅ |
| `frontend` | Read / Write | ✅ | — | — | — |
| `ux-reviewer` | **Read-only** | ✅ | — | — | — |
| `seo` | Read / Write | ✅ | — | — | — |

- **`web`** — SaaS, marketplaces, content sites, full-stack web apps.
- **`cli`** — CLI tools, MCP servers, SDKs, APIs, libraries.
- **`minimal`** — Small focused services, scripts, prototypes.
- **`research`** — Product discovery, market analysis, docs-first projects (also omits code/CI boilerplate).

---

## 📦 What's Inside

- **AI Agent Configs:** `AGENTS.md`, `CLAUDE.md`, `CODEX.md`, `GEMINI.md`, `.cursor/rules/after-change-checklist.mdc`, `.claude/settings.json`, `.claude/agents/*.md`, `.codex/agents/*.toml`
- **Living Docs (`docs/`):**
  - `docs/README.md` — documentation index + **Decision log**
  - `01-product.md` · `02-coding-standards.md` · `03-architecture.md` · `04-roadmap.md`
  - `05-configuration.md` · `06-git-workflow.md` · `07-dev-environment.md` · `08-deployment.md`
  - `docs/plans/_template.md` — 9-section implementation plan template
  - `docs/research/README.md` — sourced research rules + `**(verify)**` marker
  - `docs/archive/README.md` — *"archive, never delete"* rule (300/400-line log limits)
- **Engineering Hygiene:** `Makefile` (`help`, `init`, `hooks`, `test-quiet`, `lint`, `lint-staged`, `fix`), `.githooks/pre-commit`, `.github/workflows/ci.yml`, PR & Issue templates, `.gitignore`, `.env.example`, `.editorconfig`, `CHANGELOG.md`.

<details>
<summary><strong>Full template file tree</strong></summary>

```text
template/
├── AGENTS.md
├── CLAUDE.md
├── CODEX.md
├── GEMINI.md
├── README.md
├── CHANGELOG.md
├── Makefile
├── .env.example
├── .editorconfig
├── .gitignore
├── .claude/
│   ├── settings.json
│   └── agents/
│       ├── developer.md
│       ├── devops.md
│       ├── frontend.md
│       ├── planner.md
│       ├── qa.md
│       ├── researcher.md
│       ├── reviewer.md
│       ├── seo.md
│       ├── ux-reviewer.md
│       └── writer.md
├── .codex/
│   └── agents/
│       └── <role>.toml (10 wrappers pointing to .claude/agents/<role>.md)
├── .cursor/
│   └── rules/
│       └── after-change-checklist.mdc
├── .githooks/
│   └── pre-commit
├── .github/
│   ├── PULL_REQUEST_TEMPLATE.md
│   ├── ISSUE_TEMPLATE/
│   │   ├── bug.md
│   │   └── task.md
│   └── workflows/
│       └── ci.yml
└── docs/
    ├── README.md
    ├── 01-product.md
    ├── 02-coding-standards.md
    ├── 03-architecture.md
    ├── 04-roadmap.md
    ├── 05-configuration.md
    ├── 06-git-workflow.md
    ├── 07-dev-environment.md
    ├── 08-deployment.md
    ├── plans/
    │   ├── README.md
    │   └── _template.md
    ├── research/
    │   └── README.md
    └── archive/
        └── README.md
```

</details>

---

## 💬 Day-0 AI Kickoff Prompt

Right after running `./bootstrap.sh`, open your new repository in Claude Code, Codex, or Antigravity and paste:

```text
This repository was just bootstrapped from ai-bootstrap.
Let's fill in the foundation docs before writing any code:
1. Ask me 5–7 focused questions about the product, target users, MVP scope, tech stack, and constraints.
2. Update docs/01-product.md, docs/02-coding-standards.md, docs/03-architecture.md, docs/04-roadmap.md, AGENTS.md, and Makefile to match our chosen stack.
3. Record our initial architecture & product decisions in docs/README.md.
```

---

## 🛠️ Core Principles Baked Into Every Repo

1. **Docs are part of "done".** Code changes without matching doc/changelog updates are incomplete.
2. **Quiet tests by default.** `make test-quiet` keeps agent context focused on failures, not 500 passing lines.
3. **Issues over doc TODOs.** Bugs and tasks live in GitHub Issues; `docs/04-roadmap.md` tracks phases and goals.
4. **Archive, never delete.** When a living log passes its line limit, move the oldest finished items word-for-word to `docs/archive/`.
5. **Verify, never invent.** Unconfirmed facts about APIs, pricing, limits, or laws get tagged `**(verify)**`.
6. **Worktree-first Git flow.** Agents work in isolated worktrees branched from `development`; `main` stays releasable.

---

## 🔄 Evolving the Template

`template/` stays intentionally stack-agnostic and lean. Whenever a rule, hook, or subagent improvement proves itself in a real project, port it back into `template/` and smoke-test all four profiles:

```sh
for p in web cli minimal research; do
  ./bootstrap.sh "/tmp/test-$p" --profile "$p" --git && rm -rf "/tmp/test-$p"
done
```
