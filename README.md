# Databricks Skills

Complete set of Databricks development skills for AI coding assistants (Cursor, Claude Code, Codex), installable at the **global (user) level** so they work in every project.

All 37 skills are vendored in [`skills/`](skills/), aggregated from three upstream sources:

| Source | Skills |
|--------|--------|
| [databricks-solutions/ai-dev-kit](https://github.com/databricks-solutions/ai-dev-kit) | 26 Databricks skills (pipelines, jobs, SQL, Unity Catalog, dashboards, apps, model serving, vector search, and more) |
| [mlflow/skills](https://github.com/mlflow/skills) | 8 MLflow skills (tracing, evaluation, trace analysis, metrics) |
| [databricks/databricks-agent-skills](https://github.com/databricks/databricks-agent-skills) | 3 agent skills (`databricks` core, `databricks-apps`, `databricks-lakebase`) |

## Install globally

```bash
./install_global.sh
```

This copies every skill into:

- `~/.cursor/skills` (Cursor)
- `~/.claude/skills` (Claude Code)
- `~/.agents/skills` (Codex)

To target specific tools only:

```bash
./install_global.sh --tools cursor
```

Restart your editor/agent after installing so the new global skills are picked up.

## What's included

**Data engineering:** `databricks-spark-declarative-pipelines`, `databricks-spark-structured-streaming`, `databricks-jobs`, `databricks-bundles`, `databricks-dbsql`, `databricks-iceberg`, `databricks-zerobus-ingest`, `spark-python-data-source`, `databricks-metric-views`, `databricks-synthetic-data-gen`, `databricks-execution-compute`

**Analytics:** `databricks-aibi-dashboards`, `databricks-genie`, `databricks-unity-catalog`

**AI/ML:** `databricks-agent-bricks`, `databricks-ai-functions`, `databricks-vector-search`, `databricks-model-serving`, `databricks-mlflow-evaluation`, `databricks-unstructured-pdf-generation`

**MLflow:** `mlflow-onboarding`, `agent-evaluation`, `instrumenting-with-mlflow-tracing`, `analyze-mlflow-trace`, `retrieving-mlflow-traces`, `analyze-mlflow-chat-session`, `querying-mlflow-metrics`, `searching-mlflow-docs`

**Apps & Lakebase:** `databricks-apps-python`, `databricks-apps`, `databricks-lakebase`, `databricks-lakebase-autoscale`, `databricks-lakebase-provisioned`

**Core & reference:** `databricks` (CLI auth, data exploration), `databricks-config`, `databricks-docs`, `databricks-python-sdk`

## Optional: MCP server (executable tools)

Skills provide knowledge and patterns; the ai-dev-kit MCP server additionally provides 75+ executable Databricks tools (run SQL, manage jobs, deploy apps, etc.). To add it, run the official installer on your machine (requires [uv](https://github.com/astral-sh/uv) and the [Databricks CLI](https://docs.databricks.com/aws/en/dev-tools/cli/)):

```bash
bash <(curl -sL https://raw.githubusercontent.com/databricks-solutions/ai-dev-kit/main/install.sh) --global --mcp-only
```

For Cursor, add the MCP server it prints to **Settings → Tools & MCP → New MCP Server** and toggle it on.

## Updating skills

Re-run the aggregation from upstream (clone the three source repos and copy the skill folders into `skills/`), then re-run `./install_global.sh`.
