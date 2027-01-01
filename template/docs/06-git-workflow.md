# 06 · Git workflow

Repository: **github.com/{{GITHUB_REPO}}**.

## 1. Branches

| Branch | Purpose | Deploys to | Who merges |
|---|---|---|---|
| `main` | Always releasable production code | production | Release PR from `development` |
| `development` | Integration of finished work | staging (if configured) | Feature/fix PRs after review + green checks |
| `feature/<id>-<short-name>`, `fix/<id>-<short-name>`, `docs/<id>-<short-name>` | One GitHub Issue | none | PR → `development` |
| `hotfix/<id>-<short-name>` | Urgent production fix (from `main`) | none | PR → `main`, then merge `main` back into `development` |

Rules:
- Branch from `development` (hotfixes from `main`). Keep branches short-lived.
- Never push directly to `main` or `development`.
- Squash-merge feature PRs into `development`; use a merge commit for `development → main` release PRs.
- Always work in a dedicated git worktree (or isolated subagent workspace) so the main checkout stays clean on `development`.
- Delete merged branches.

## 2. Commits

- Present tense, imperative, short subject: `Add user settings form (#12)`.
- One logical change per commit; do not mix unrelated formatting into feature commits.
- Never commit `.env`, keys, dumps, or files from `tmp/`.

## 3. Pull requests

- Describe what changed, why, and which checks ran (`make lint`, `make test-quiet`, manual/browser checks).
- Include `Closes #<id>` so merging into `development` closes the issue.
- Update relevant `docs/` and the decision log in `docs/README.md` in the same PR.

## 4. Releases

1. Open a PR `development → main` titled `Release YYYY-MM-DD` summarizing merged changes.
2. Verify staging / CI checks pass, then merge with a merge commit.
3. Tag the release commit (`git tag vYYYY.MM.DD && git push --tags`, or semver `vX.Y.Z` for packages/libraries) and update `CHANGELOG.md`.

## 5. Issues and project board

Track every task and bug as a GitHub Issue on `{{GITHUB_REPO}}` — never as a TODO list inside docs.

1. **Search first:** `gh issue list --state all --search "<keywords>"`.
2. **Create:** `gh issue create` with clear location (`file:line` or URL), actual → expected, and no secrets/PII.
3. **Start:** branch as `<type>/<id>-<short-name>`.
4. **Finish:** include a regression test for bugs and `Closes #<id>` in the PR.
