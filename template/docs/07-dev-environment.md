# 07 · Dev environment

## 1. Prerequisites

- Git
- Make
- *(Add Docker / runtime versions here once the stack is chosen)*

## 2. First-time setup

```sh
make init
make up
make test-quiet
```

## 3. Common commands

Run `make help` for the live list.

| Command | Purpose |
|---|---|
| `make init` | Create `.env`, configure `.githooks`, install dependencies |
| `make hooks` | Point Git `core.hooksPath` to `.githooks` |
| `make up` / `make down` | Start / stop local environment |
| `make lint` | Run linters, format checks, and static analysis |
| `make fix` | Auto-fix formatting and lint issues |
| `make test-quiet` | Run tests quietly (failures + summary only — preferred for AI agents) |
| `make test` | Run full verbose test output |

## 4. Troubleshooting

<!-- Document recurring local setup issues and their fixes here. -->
