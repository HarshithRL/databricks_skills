#!/usr/bin/env bash
#
# Install all Databricks development skills globally (user level).
#
# Copies every skill in ./skills into the global skills directories of
# supported AI coding tools, so the skills are available in every project:
#
#   Cursor       ~/.cursor/skills
#   Claude Code  ~/.claude/skills
#   Codex        ~/.agents/skills
#
# Usage:
#   ./install_global.sh                 # install for all tools above
#   ./install_global.sh --tools cursor  # install for specific tools (comma-separated)
#
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_SRC="$SCRIPT_DIR/skills"

TOOLS="cursor,claude,codex"

while [ $# -gt 0 ]; do
    case $1 in
        --tools) TOOLS="$2"; shift 2 ;;
        -h|--help)
            grep '^#' "$0" | sed 's/^# \{0,1\}//'
            exit 0 ;;
        *) echo "Unknown option: $1 (use -h for help)" >&2; exit 1 ;;
    esac
done

[ -d "$SKILLS_SRC" ] || { echo "skills/ directory not found next to this script" >&2; exit 1; }

dirs=()
for tool in ${TOOLS//,/ }; do
    case $tool in
        cursor) dirs+=("$HOME/.cursor/skills") ;;
        claude) dirs+=("$HOME/.claude/skills") ;;
        codex)  dirs+=("$HOME/.agents/skills") ;;
        *) echo "Unknown tool: $tool (supported: cursor, claude, codex)" >&2; exit 1 ;;
    esac
done

count=$(find "$SKILLS_SRC" -mindepth 1 -maxdepth 1 -type d | wc -l | tr -d ' ')

for base in "${dirs[@]}"; do
    mkdir -p "$base"
    for src in "$SKILLS_SRC"/*/; do
        name=$(basename "$src")
        rm -rf "${base:?}/$name"
        cp -r "$src" "$base/$name"
    done
    echo "Installed $count skills -> $base"
done

echo "Done. Restart your editor/agent so it picks up the new global skills."
