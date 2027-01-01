# 02 · Coding standards

Source of truth for code style, architecture discipline, and testing in {{PROJECT_NAME}}.

## 1. General principles

- **Simplest solution first:** prefer the smallest change that fully solves the task. No speculative abstractions, no single-implementation interfaces without a concrete reason.
- **Separate refactoring from behavior changes:** do not mix broad reformatting or structural refactoring into a feature/fix PR.
- **Deferred work:** use `shortcut: <why and what triggers revisiting>` instead of vague `TODO` comments.
- **One place per rule:** centralize validation, permissions, formatting, and domain invariants rather than duplicating them across controllers/views/scripts.
- **Fail closed:** authorization and access checks must deny by default.

## 2. Stack-specific rules

<!-- Fill in once the tech stack is chosen (e.g., PHP/Yii2, TypeScript/Node, Python, Go). -->

- Language / runtime version:
- Linter & formatter:
- Static analysis / typecheck:
- Layer boundaries (controllers/handlers → services/domain → repositories/storage):

## 3. Database & migrations

- Before the first production deploy: table changes may rewrite the original migration with no data-migration steps for old rows.
- After the first production deploy: every migration MUST be backward compatible with the currently running release.

## 4. Frontend & UI (if applicable)

- Keep business logic out of views/templates.
- Escape all untrusted output at the point of rendering.
- Use design tokens / shared components rather than ad-hoc styles.

## 5. Testing & verification

- **Test everything you change:** happy paths, error paths, permission/ownership checks, edge cases, and bug fixes (a bug fix starts with a failing regression test).
- **Quiet output for AI agents:** `make test-quiet` must print only failures, skips, warnings, and a concise summary.
- **Required before finishing:** `make lint` and `make test-quiet` must pass.
