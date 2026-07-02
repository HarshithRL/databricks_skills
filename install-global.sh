#!/usr/bin/env bash
#
# Install every Databricks skill in this repo at USER/GLOBAL level, so it is
# available to every project you open with the tool(s) below - not just the
# repo you happen to be sitting in.
#
# Source of truth for the skill content: databricks-solutions/ai-dev-kit
# (https://github.com/databricks-solutions/ai-dev-kit). This script only
# copies the already-vendored `skills/` folder into each tool's global skills
# directory, so it works fully offline and is idempotent.
#
# Usage:
#   ./install-global.sh                      # install for every supported tool found on PATH
#   ./install-global.sh --tools cursor,claude # install for specific tools only
#   ./install-global.sh --force               # overwrite existing global skills
#
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_SRC="$SCRIPT_DIR/skills"
TOOLS=""
FORCE=false

G='\033[0;32m' Y='\033[1;33m' R='\033[0;31m' B='\033[1m' N='\033[0m'
ok()   { echo -e "  ${G}✓${N} $*"; }
warn() { echo -e "  ${Y}!${N} $*"; }
die()  { echo -e "  ${R}✗${N} $*" >&2; exit 1; }

while [ $# -gt 0 ]; do
    case "$1" in
        --tools)  TOOLS="$2"; shift 2 ;;
        -f|--force) FORCE=true; shift ;;
        -h|--help)
            echo "Usage: $0 [--tools claude,cursor,codex,gemini,copilot] [--force]"
            exit 0 ;;
        *) die "Unknown option: $1 (use -h for help)" ;;
    esac
done

[ -d "$SKILLS_SRC" ] || die "skills/ directory not found next to this script ($SKILLS_SRC)"

# Map tool name -> global skills directory (matches databricks-solutions/ai-dev-kit conventions)
declare -A TOOL_DIRS=(
    [claude]="$HOME/.claude/skills"
    [cursor]="$HOME/.cursor/skills"
    [codex]="$HOME/.agents/skills"
    [gemini]="$HOME/.gemini/skills"
    [antigravity]="$HOME/.gemini/antigravity/skills"
    [copilot]="$HOME/.github/skills"
    [windsurf]="$HOME/.codeium/windsurf/skills"
    [opencode]="$HOME/.config/opencode/skills"
    [kiro]="$HOME/.kiro/skills"
)

detect_tools() {
    local detected=""
    command -v claude      >/dev/null 2>&1 && detected="$detected claude"
    command -v cursor      >/dev/null 2>&1 && detected="$detected cursor"
    command -v codex       >/dev/null 2>&1 && detected="$detected codex"
    { command -v gemini >/dev/null 2>&1 || [ -f "$HOME/.gemini/local/gemini" ]; } && detected="$detected gemini"
    command -v code        >/dev/null 2>&1 && detected="$detected copilot"
    command -v windsurf    >/dev/null 2>&1 && detected="$detected windsurf"
    command -v opencode    >/dev/null 2>&1 && detected="$detected opencode"
    command -v kiro        >/dev/null 2>&1 && detected="$detected kiro"
    echo "$detected"
}

if [ -n "$TOOLS" ]; then
    TOOLS="$(echo "$TOOLS" | tr ',' ' ')"
else
    TOOLS="$(detect_tools)"
    if [ -z "$TOOLS" ]; then
        warn "No known AI coding tool detected on PATH — installing for all supported tools anyway."
        TOOLS="claude cursor codex gemini copilot windsurf opencode kiro"
    fi
fi

echo -e "${B}Installing $(ls "$SKILLS_SRC" | wc -l | tr -d ' ') Databricks skills globally${N}"
echo ""

for tool in $TOOLS; do
    dest="${TOOL_DIRS[$tool]:-}"
    if [ -z "$dest" ]; then
        warn "Unknown tool '$tool', skipping"
        continue
    fi

    mkdir -p "$dest"
    for skill_dir in "$SKILLS_SRC"/*/; do
        name="$(basename "$skill_dir")"
        target="$dest/$name"
        if [ -e "$target" ] && [ "$FORCE" = false ]; then
            warn "$tool: $name already exists at ${target/#$HOME/\~} (use --force to overwrite)"
            continue
        fi
        rm -rf "$target"
        cp -r "$skill_dir" "$target"
    done
    ok "$tool → ${dest/#$HOME/\~}"
done

echo ""
echo -e "${B}Done.${N} Restart your AI coding tool (or start a new session) to pick up the skills."
