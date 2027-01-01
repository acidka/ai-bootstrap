# 05 · Configuration

Every environment variable used by {{PROJECT_NAME}} MUST be listed here and in `.env.example`. Never hard-code hosts,
credentials, or secrets in source code.

| Variable | Required | Default | Purpose |
|---|---|---|---|
| `APP_ENV` | yes | `dev` | Environment (`dev`, `test`, `staging`, `prod`) |
| `APP_DEBUG` | no | `false` | Verbose error reporting (never `true` in `prod`) |
| `APP_URL` | yes | `http://localhost:8080` | Canonical base URL |

## Rules

- Read config through one centralized config/env helper rather than scattering raw `getenv` / `process.env` calls.
- Keep `.env` local and git-ignored; update `.env.example` and any production/deployment env templates in the same PR.
- Never print secret values in logs, error pages, or CI output.
