#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TEMPLATE_DIR="$SCRIPT_DIR/template"

usage() {
    cat <<'EOF'
Usage: ./bootstrap.sh <target-dir> [options]

Initialize a new AI-agent-ready project from ai-bootstrap/template.

Options:
  --name <name>         Human-readable project name (e.g. "Acme App")
  --slug <slug>         Lowercase slug for packages/paths (default: target dir basename)
  --profile <profile>   Role profile: web | cli | minimal | research (default: web)
  --repo <owner/repo>   GitHub repository (e.g. "acidka/acme-app")
  --lang <code>         Default user-facing language (default: en)
  --git                 Initialize git repo with main + development branches and .githooks
  --no-git              Skip git initialization (default in non-interactive mode)
  --force               Allow writing into a non-empty target directory
  -h, --help            Show this help

Profiles:
  web       planner, developer, frontend, writer, seo, qa, reviewer, ux-reviewer, devops, researcher
  cli       planner, developer, qa, reviewer, devops, researcher
  minimal   planner, developer, qa, reviewer
  research  planner, writer, researcher
EOF
}

TARGET_DIR=""
PROJECT_NAME=""
PROJECT_SLUG=""
PROFILE=""
GITHUB_REPO=""
UI_LANG=""
INIT_GIT=""
FORCE=0

while [ $# -gt 0 ]; do
    case "$1" in
        -h|--help)
            usage
            exit 0
            ;;
        --name)
            PROJECT_NAME="${2:?--name requires a value}"
            shift 2
            ;;
        --slug)
            PROJECT_SLUG="${2:?--slug requires a value}"
            shift 2
            ;;
        --profile)
            PROFILE="${2:?--profile requires a value}"
            shift 2
            ;;
        --repo)
            GITHUB_REPO="${2:?--repo requires a value}"
            shift 2
            ;;
        --lang)
            UI_LANG="${2:?--lang requires a value}"
            shift 2
            ;;
        --git)
            INIT_GIT="yes"
            shift
            ;;
        --no-git)
            INIT_GIT="no"
            shift
            ;;
        --force)
            FORCE=1
            shift
            ;;
        -*)
            printf 'Unknown option: %s\n\n' "$1" >&2
            usage >&2
            exit 2
            ;;
        *)
            if [ -n "$TARGET_DIR" ]; then
                printf 'Unexpected argument: %s\n\n' "$1" >&2
                usage >&2
                exit 2
            fi
            TARGET_DIR="$1"
            shift
            ;;
    esac
done

if [ -z "$TARGET_DIR" ]; then
    usage >&2
    exit 2
fi

if [ ! -d "$TEMPLATE_DIR" ]; then
    printf 'Error: template directory not found at %s\n' "$TEMPLATE_DIR" >&2
    exit 1
fi

DEFAULT_SLUG="$(basename "$TARGET_DIR" | tr '[:upper:]' '[:lower:]' | sed -E 's/[^a-z0-9._-]+/-/g; s/^-+|-+$//g')"
[ -n "$DEFAULT_SLUG" ] || DEFAULT_SLUG="my-project"

INTERACTIVE=0
if [ -t 0 ] && [ -z "$PROJECT_NAME" ] && [ -z "$PROFILE" ]; then
    INTERACTIVE=1
fi

prompt_default() {
    local label="$1"
    local default_val="$2"
    local answer=""
    printf '%s [%s]: ' "$label" "$default_val" >&2
    IFS= read -r answer || true
    if [ -z "$answer" ]; then
        printf '%s' "$default_val"
    else
        printf '%s' "$answer"
    fi
}

if [ "$INTERACTIVE" -eq 1 ]; then
    PROJECT_SLUG="${PROJECT_SLUG:-$(prompt_default "Project slug" "$DEFAULT_SLUG")}"
    PROJECT_NAME="${PROJECT_NAME:-$(prompt_default "Project name" "$PROJECT_SLUG")}"
    PROFILE="${PROFILE:-$(prompt_default "Profile (web/cli/minimal/research)" "web")}"
    GITHUB_REPO="${GITHUB_REPO:-$(prompt_default "GitHub repo (owner/name)" "owner/$PROJECT_SLUG")}"
    UI_LANG="${UI_LANG:-$(prompt_default "Default UI language (en/uk/...)" "en")}"
    if [ -z "$INIT_GIT" ]; then
        INIT_GIT="$(prompt_default "Initialize git with main+development & hooks? (yes/no)" "yes")"
    fi
else
    PROJECT_SLUG="${PROJECT_SLUG:-$DEFAULT_SLUG}"
    PROJECT_NAME="${PROJECT_NAME:-$PROJECT_SLUG}"
    PROFILE="${PROFILE:-web}"
    GITHUB_REPO="${GITHUB_REPO:-owner/$PROJECT_SLUG}"
    UI_LANG="${UI_LANG:-en}"
    INIT_GIT="${INIT_GIT:-no}"
fi

case "$PROFILE" in
    web)
        KEEP_ROLES="planner developer frontend writer seo qa reviewer ux-reviewer devops researcher"
        ;;
    cli)
        KEEP_ROLES="planner developer qa reviewer devops researcher"
        ;;
    minimal)
        KEEP_ROLES="planner developer qa reviewer"
        ;;
    research)
        KEEP_ROLES="planner writer researcher"
        ;;
    *)
        printf 'Error: invalid profile "%s" (expected: web, cli, minimal, research)\n' "$PROFILE" >&2
        exit 2
        ;;
esac

ALL_ROLES="planner developer frontend writer seo qa reviewer ux-reviewer devops researcher"

if [ -e "$TARGET_DIR" ] && [ -n "$(ls -A "$TARGET_DIR" 2>/dev/null || true)" ] && [ "$FORCE" -ne 1 ]; then
    printf 'Error: target directory "%s" is not empty. Pass --force to overwrite.\n' "$TARGET_DIR" >&2
    exit 1
fi

mkdir -p "$TARGET_DIR"
cp -R "$TEMPLATE_DIR"/. "$TARGET_DIR"/

TODAY="$(date +%Y-%m-%d)"

# Escape replacement values for sed (|, &, \)
sed_escape() {
    printf '%s' "$1" | sed -e 's/[\\&|]/\\&/g'
}

ESC_NAME="$(sed_escape "$PROJECT_NAME")"
ESC_SLUG="$(sed_escape "$PROJECT_SLUG")"
ESC_REPO="$(sed_escape "$GITHUB_REPO")"
ESC_LANG="$(sed_escape "$UI_LANG")"
ESC_DATE="$(sed_escape "$TODAY")"

# Replace placeholders in all text files
while IFS= read -r -d '' file; do
    sed -i.bak \
        -e "s|{{PROJECT_NAME}}|$ESC_NAME|g" \
        -e "s|{{PROJECT_SLUG}}|$ESC_SLUG|g" \
        -e "s|{{GITHUB_REPO}}|$ESC_REPO|g" \
        -e "s|{{UI_LANG}}|$ESC_LANG|g" \
        -e "s|{{DATE}}|$ESC_DATE|g" \
        "$file"
    rm -f "$file.bak"
done < <(find "$TARGET_DIR" -type f -print0)

# Prune roles not in the selected profile
role_in_list() {
    local needle="$1"
    local list="$2"
    local item
    for item in $list; do
        if [ "$item" = "$needle" ]; then
            return 0
        fi
    done
    return 1
}

for role in $ALL_ROLES; do
    if ! role_in_list "$role" "$KEEP_ROLES"; then
        rm -f "$TARGET_DIR/.claude/agents/$role.md"
        rm -f "$TARGET_DIR/.codex/agents/$role.toml"
        # Remove the role row from CLAUDE.md, CODEX.md, GEMINI.md tables
        for doc in CLAUDE.md CODEX.md GEMINI.md; do
            if [ -f "$TARGET_DIR/$doc" ]; then
                awk -v r="\`$role\`" '$0 !~ ("^\\| " r " \\|")' "$TARGET_DIR/$doc" > "$TARGET_DIR/$doc.tmp"
                mv "$TARGET_DIR/$doc.tmp" "$TARGET_DIR/$doc"
            fi
        done
    fi
done

# For research-only profile, remove code/CI scaffolding that isn't needed
if [ "$PROFILE" = "research" ]; then
    rm -rf "$TARGET_DIR/.githooks" "$TARGET_DIR/.github/workflows" "$TARGET_DIR/.editorconfig" \
           "$TARGET_DIR/.env.example" "$TARGET_DIR/Makefile" \
           "$TARGET_DIR/docs/02-coding-standards.md" "$TARGET_DIR/docs/05-configuration.md" \
           "$TARGET_DIR/docs/07-dev-environment.md" "$TARGET_DIR/docs/08-deployment.md"
else
    chmod +x "$TARGET_DIR/.githooks/pre-commit"
fi

# Create git-ignored tmp directory placeholder? No, keep clean; tmp/ is in .gitignore.

if [ "$INIT_GIT" = "yes" ] || [ "$INIT_GIT" = "y" ]; then
    (
        cd "$TARGET_DIR"
        if [ ! -d .git ]; then
            git init -b main >/dev/null
        fi
        if [ -d .githooks ]; then
            git config core.hooksPath .githooks
        fi
        git add -A
        git commit -m "Bootstrap project from ai-bootstrap ($PROFILE profile)" >/dev/null
        git checkout -b development >/dev/null
    )
fi

printf '\nBootstrapped "%s" (%s) at %s\n' "$PROJECT_NAME" "$PROFILE" "$TARGET_DIR"
printf 'Roles: %s\n' "$KEEP_ROLES"
if [ "$INIT_GIT" = "yes" ] || [ "$INIT_GIT" = "y" ]; then
    printf 'Git: initialized (branches: main, development; hooks: .githooks)\n'
fi
printf '\nNext step: open %s in your AI agent and fill in docs/01-product.md and docs/03-architecture.md.\n' "$TARGET_DIR"
