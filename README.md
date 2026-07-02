# databricks_skills

Everything you need to teach an AI coding assistant how to build on Databricks — vendored, version-controlled, and installable at the **global (user) level** so it's available in *every* project, not just one repo.

This repo is a self-contained snapshot of the skill content published by [`databricks-solutions/ai-dev-kit`](https://github.com/databricks-solutions/ai-dev-kit) (Databricks' official AI Dev Kit), plus a one-command installer that copies it into the global skills directory of whichever AI coding tool(s) you use.

## What's included

- **36 skills** in [`skills/`](skills/) — see [`SKILLS_INDEX.md`](SKILLS_INDEX.md) for the full catalog with descriptions.
  - 24 Databricks skills (Jobs, Spark Declarative Pipelines, Unity Catalog, Model Serving, Vector Search, Genie, Agent Bricks, AI/BI Dashboards, Lakebase, DBSQL, Iceberg, Bundles, Apps, Python SDK, synthetic data, and more)
  - 8 MLflow skills (agent evaluation, tracing, trace/session debugging, metrics, docs search) mirrored from [`mlflow/skills`](https://github.com/mlflow/skills)
  - 3 Databricks Agent skills (`databricks`, `databricks-apps`, `databricks-lakebase`) mirrored from [`databricks/databricks-agent-skills`](https://github.com/databricks/databricks-agent-skills)
- Each skill is a `SKILL.md` (+ supporting reference docs) following the [Agent Skills](https://code.claude.com/docs/en/skills) format that Claude Code, Cursor, Codex, Gemini CLI, GitHub Copilot, Windsurf, OpenCode, and Kiro all understand.
- [`install-global.sh`](install-global.sh) — copies `skills/` into the correct global directory for each detected/requested tool. Fully offline, idempotent, no Databricks credentials required.

## Install globally (all tools, one command)

```bash
git clone https://github.com/HarshithRL/databricks_skills.git
cd databricks_skills
./install-global.sh
```

This auto-detects which AI coding tools are installed and copies all 36 skills into their **user-level** (global) skills directory:

| Tool | Global skills directory |
|------|--------------------------|
| Claude Code | `~/.claude/skills` |
| Cursor | `~/.cursor/skills` |
| OpenAI Codex | `~/.agents/skills` |
| Gemini CLI | `~/.gemini/skills` |
| Antigravity | `~/.gemini/antigravity/skills` |
| GitHub Copilot | `~/.github/skills` |
| Windsurf | `~/.codeium/windsurf/skills` |
| OpenCode | `~/.config/opencode/skills` |
| Kiro | `~/.kiro/skills` |

Because it's global (not project-scoped), the skills load automatically no matter which repository or directory you're working in.

### Install for specific tools only

```bash
./install-global.sh --tools cursor,claude
```

### Re-sync after an update (overwrite existing)

```bash
./install-global.sh --force
```

## Using the official installer instead

If you'd rather pull the latest skills directly from Databricks (requires network access) and also want the MCP server (75+ executable Databricks tools) or Genie Code upload, use the upstream installer with the `--global` flag:

```bash
# Skills only, all tools, global scope
bash <(curl -sL https://raw.githubusercontent.com/databricks-solutions/ai-dev-kit/main/install.sh) \
  --global --skills-only --skills-profile all --tools cursor,claude,codex,gemini

# Full kit (skills + MCP server with 75+ Databricks tools), global scope
bash <(curl -sL https://raw.githubusercontent.com/databricks-solutions/ai-dev-kit/main/install.sh) --global
```

The full kit additionally requires [`uv`](https://github.com/astral-sh/uv) and, to actually call Databricks, the [Databricks CLI](https://docs.databricks.com/aws/en/dev-tools/cli/) authenticated to a workspace (`databricks auth login`). This repo's `skills/` + `install-global.sh` intentionally skip that requirement — they only install the knowledge/patterns (no live Databricks connection needed).

## Updating the vendored skills

The `skills/` directory is a point-in-time snapshot. To refresh it from upstream:

```bash
bash <(curl -sL https://raw.githubusercontent.com/databricks-solutions/ai-dev-kit/main/install.sh) \
  --global --silent --skills-only --skills-profile all --tools cursor --force
rm -rf skills && cp -r ~/.cursor/skills skills
```

Then commit the updated `skills/` directory.

## License

The vendored skill content originates from Databricks, Inc. ([`databricks-solutions/ai-dev-kit`](https://github.com/databricks-solutions/ai-dev-kit), licensed under the [Databricks License](https://databricks.com/db-license-source)), the [MLflow project](https://github.com/mlflow/skills), and [`databricks/databricks-agent-skills`](https://github.com/databricks/databricks-agent-skills). See each upstream repository for its license terms.
