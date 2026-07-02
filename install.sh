#!/usr/bin/env bash
#
# Databricks Skills Installer
#
# Installs the bundled Databricks Agent Skills so your AI coding assistant
# (Cursor by default) can use them. Skills are auto-discovered once placed in
# the tool's skills directory -- no registration step required.
#
# Default behaviour: install ALL skills GLOBALLY for Cursor (~/.cursor/skills),
# making them available across every project on this machine.
#
# Usage:
#   ./install.sh                          # all skills, global, Cursor
#   ./install.sh --project                # install into ./.cursor/skills instead
#   ./install.sh --tool claude            # install for Claude Code (~/.claude/skills)
#   ./install.sh --tool all               # install for cursor, claude, codex and agents
#   ./install.sh --dest /custom/skills    # install into an explicit directory
#   ./install.sh --list                   # list bundled skills and exit
#   ./install.sh --force                  # overwrite existing skill folders
#   ./install.sh databricks-jobs databricks-genie   # install only named skills
#
set -euo pipefail

RED='\033[0;31m'; GREEN='\033[0;32m'; YELLOW='\033[1;33m'; BLUE='\033[0;34m'; BOLD='\033[1m'; NC='\033[0m'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_SRC="$SCRIPT_DIR/skills"

SCOPE="global"          # global | project
TOOL="cursor"           # cursor | claude | codex | agents | all
DEST=""                 # explicit destination overrides tool/scope
FORCE=false
REQUESTED_SKILLS=()

info()  { printf "${BLUE}==>${NC} %b\n" "$1"; }
ok()    { printf "${GREEN}✓${NC} %b\n" "$1"; }
warn()  { printf "${YELLOW}!${NC} %b\n" "$1"; }
err()   { printf "${RED}✗${NC} %b\n" "$1" >&2; }

usage() {
    sed -n '2,26p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//'
    exit 0
}

list_skills() {
    printf "${BOLD}Bundled Databricks skills:${NC}\n"
    for d in "$SKILLS_SRC"/*/; do
        [ -d "$d" ] || continue
        name="$(basename "$d")"
        desc="$(awk '
            /^description:/ {
                line=$0
                sub(/^description:[[:space:]]*/, "", line)
                gsub(/^["'\'']|["'\'']$/, "", line)
                if (line == ">-" || line == ">" || line == "|" || line == "|-" || line == "") {
                    getline line
                    sub(/^[[:space:]]+/, "", line)
                }
                print line
                exit
            }' "$d/SKILL.md" 2>/dev/null | cut -c1-90)"
        printf "  ${GREEN}%-40s${NC} %s\n" "$name" "$desc"
    done
    exit 0
}

# ---- parse args ----
while [ $# -gt 0 ]; do
    case "$1" in
        -g|--global)  SCOPE="global"; shift ;;
        -p|--project) SCOPE="project"; shift ;;
        -t|--tool)    TOOL="${2:-}"; shift 2 ;;
        -d|--dest)    DEST="${2:-}"; shift 2 ;;
        -f|--force)   FORCE=true; shift ;;
        -l|--list)    list_skills ;;
        -h|--help)    usage ;;
        -*)           err "Unknown option: $1"; exit 1 ;;
        *)            REQUESTED_SKILLS+=("$1"); shift ;;
    esac
done

if [ ! -d "$SKILLS_SRC" ]; then
    err "Skills directory not found at: $SKILLS_SRC"
    exit 1
fi

# ---- resolve destination(s) ----
tool_dir() {
    local tool="$1" base
    if [ "$SCOPE" = "global" ]; then base="$HOME"; else base="$(pwd)"; fi
    case "$tool" in
        cursor) echo "$base/.cursor/skills" ;;
        claude) echo "$base/.claude/skills" ;;
        codex)  echo "$base/.codex/skills" ;;
        agents) echo "$base/.agents/skills" ;;
        *) err "Unknown tool: $tool (expected cursor|claude|codex|agents|all)"; exit 1 ;;
    esac
}

DEST_DIRS=()
if [ -n "$DEST" ]; then
    DEST_DIRS+=("$DEST")
elif [ "$TOOL" = "all" ]; then
    for t in cursor claude codex agents; do DEST_DIRS+=("$(tool_dir "$t")"); done
else
    DEST_DIRS+=("$(tool_dir "$TOOL")")
fi

# ---- resolve skill list ----
AVAILABLE=()
for d in "$SKILLS_SRC"/*/; do [ -d "$d" ] && AVAILABLE+=("$(basename "$d")"); done

if [ "${#REQUESTED_SKILLS[@]}" -eq 0 ]; then
    SKILLS=("${AVAILABLE[@]}")
else
    SKILLS=()
    for req in "${REQUESTED_SKILLS[@]}"; do
        found=false
        for a in "${AVAILABLE[@]}"; do [ "$a" = "$req" ] && found=true && break; done
        if [ "$found" = true ]; then SKILLS+=("$req"); else err "Skill not found: $req"; exit 1; fi
    done
fi

# ---- install ----
info "Scope: ${BOLD}$SCOPE${NC}  |  Skills to install: ${BOLD}${#SKILLS[@]}${NC}"
for dest in "${DEST_DIRS[@]}"; do
    info "Installing into: ${BOLD}$dest${NC}"
    mkdir -p "$dest"
    installed=0; skipped=0
    for skill in "${SKILLS[@]}"; do
        target="$dest/$skill"
        if [ -e "$target" ] && [ "$FORCE" != true ]; then
            warn "exists, skipping (use --force): $skill"
            skipped=$((skipped+1))
            continue
        fi
        rm -rf "$target"
        cp -r "$SKILLS_SRC/$skill" "$target"
        installed=$((installed+1))
    done
    ok "$dest → installed $installed, skipped $skipped"
done

echo
ok "Done. Restart your AI assistant (or reload the window) if skills don't appear immediately."
