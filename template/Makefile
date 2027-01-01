.PHONY: help init hooks up down restart build logs test test-quiet lint lint-staged fix

help: ## Show available commands
	@grep -E '^[a-zA-Z0-9_-]+:.*?## ' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-16s\033[0m %s\n", $$1, $$2}'

init: ## First-time setup (.env, git hooks, dependencies)
	@test -f .env || (cp .env.example .env && echo ".env created from .env.example")
	@$(MAKE) --no-print-directory hooks
	@echo "Configure stack-specific init steps in Makefile (e.g. docker compose build/up, composer/npm install, migrate)."

hooks: ## Configure Git to use .githooks
	@if [ -d .git ]; then git config core.hooksPath .githooks; fi

up: ## Start local environment
	@echo "TODO: wire 'up' for {{PROJECT_SLUG}} (e.g. docker compose up -d)"

down: ## Stop local environment
	@echo "TODO: wire 'down' for {{PROJECT_SLUG}} (e.g. docker compose down)"

restart: down up ## Restart local environment

build: ## Build containers / artifacts
	@echo "TODO: wire 'build' for {{PROJECT_SLUG}}"

logs: ## Tail local logs
	@echo "TODO: wire 'logs' for {{PROJECT_SLUG}}"

test: ## Run full test suite (verbose)
	@echo "TODO: wire 'test' for {{PROJECT_SLUG}}"

test-quiet: ## Run tests quietly (failures, warnings, and summary only — preferred for AI agents)
	@echo "TODO: wire 'test-quiet' for {{PROJECT_SLUG}}"

lint: ## Run linters, format checks, and static analysis
	@echo "TODO: wire 'lint' for {{PROJECT_SLUG}}"

lint-staged: ## Lint only staged files (called by .githooks/pre-commit)
	@echo "lint-staged: no linters configured yet (wire in Makefile)"

fix: ## Auto-fix code style issues
	@echo "TODO: wire 'fix' for {{PROJECT_SLUG}}"
