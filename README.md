# Databricks Skills

All Databricks development [Agent Skills](https://cursor.com/docs/skills) from the
[Databricks AI Dev Kit](https://github.com/databricks-solutions/ai-dev-kit), vendored
here so you can install them **globally** for your AI coding assistant in one command.

Skills teach your assistant Databricks patterns and best practices (Jobs, Spark
Declarative Pipelines, Unity Catalog, Genie, Model Serving, Vector Search, Apps, and
more). Once installed into a skills directory, they are **auto-discovered** — there is
no registration step. The agent decides when to use each skill based on its
`description`.

## Quick start (global, Cursor)

Install every Databricks skill globally so they are available in **all** your projects:

```bash
./install.sh
```

This copies each skill into `~/.cursor/skills/`, Cursor's user-level skills directory.
Restart Cursor (or run **Developer: Reload Window**) if skills don't show up
immediately under **Customize → Skills**.

## Usage

```bash
./install.sh                       # all skills, global, Cursor (default)
./install.sh --project             # install into ./.cursor/skills for the current repo
./install.sh --tool claude         # install for Claude Code (~/.claude/skills)
./install.sh --tool all            # install for cursor, claude, codex, and agents
./install.sh --dest /custom/path   # install into an explicit directory
./install.sh --list                # list bundled skills and exit
./install.sh --force               # overwrite existing skill folders
./install.sh databricks-jobs databricks-genie   # install only the named skills
```

### Options

| Flag | Description |
|------|-------------|
| `-g, --global` | Install for all projects (default). Uses `~/<tool>/skills`. |
| `-p, --project` | Install into the current directory: `./.cursor/skills` (or the chosen tool). |
| `-t, --tool <name>` | Target tool: `cursor` (default), `claude`, `codex`, `agents`, or `all`. |
| `-d, --dest <dir>` | Install into an explicit directory, overriding tool/scope. |
| `-f, --force` | Overwrite skill folders that already exist. |
| `-l, --list` | List bundled skills with descriptions. |
| `-h, --help` | Show help. |

### Where skills are installed

| Tool | Global (`--global`) | Project (`--project`) |
|------|---------------------|-----------------------|
| Cursor | `~/.cursor/skills/` | `./.cursor/skills/` |
| Claude Code | `~/.claude/skills/` | `./.claude/skills/` |
| Codex | `~/.codex/skills/` | `./.codex/skills/` |
| agents | `~/.agents/skills/` | `./.agents/skills/` |

Cursor also reads `~/.agents/skills`, `~/.claude/skills`, and `~/.codex/skills`
globally, so most assistants pick these up automatically.

## Included skills

26 Databricks skills are bundled under [`skills/`](skills/):

| Skill | Focus |
|-------|-------|
| `databricks-agent-bricks` | Knowledge Assistants, Genie Spaces, Supervisor Agents |
| `databricks-ai-functions` | Built-in AI Functions (classify, extract, query, forecast, parse) |
| `databricks-aibi-dashboards` | AI/BI (Lakeview) dashboards |
| `databricks-apps-python` | Databricks Apps (AppKit / Dash / Streamlit) with FM integration |
| `databricks-bundles` | Declarative Automation Bundles (Asset Bundles / DABs) |
| `databricks-config` | Workspace connections, profiles, authentication |
| `databricks-dbsql` | Databricks SQL — scripting, MVs, geospatial, federation |
| `databricks-docs` | Documentation reference via `llms.txt` |
| `databricks-execution-compute` | Execute code and manage compute (serverless, clusters, warehouses) |
| `databricks-genie` | Genie Spaces — create, curate, query via Conversation API |
| `databricks-iceberg` | Apache Iceberg — managed tables, UniForm, IRC, interop |
| `databricks-jobs` | Lakeflow Jobs — workflow orchestration |
| `databricks-lakebase-autoscale` | Lakebase Autoscale — managed PostgreSQL |
| `databricks-lakebase-provisioned` | Lakebase Provisioned — connections and reverse ETL |
| `databricks-metric-views` | Unity Catalog Metric Views |
| `databricks-mlflow-evaluation` | MLflow 3 GenAI evaluation and trace analysis |
| `databricks-model-serving` | Model Serving — deploy MLflow models and AI agents |
| `databricks-python-sdk` | Python SDK, Databricks Connect, CLI, REST API |
| `databricks-spark-declarative-pipelines` | Spark Declarative Pipelines (SDP/LDP/DLT) |
| `databricks-spark-structured-streaming` | Structured Streaming patterns |
| `databricks-synthetic-data-gen` | Synthetic test data generation |
| `databricks-unity-catalog` | System tables, volumes, governance |
| `databricks-unstructured-pdf-generation` | Generate synthetic PDFs for RAG |
| `databricks-vector-search` | Vector Search — endpoints, indexes, queries for RAG |
| `databricks-zerobus-ingest` | Zerobus Ingest — gRPC ingestion into Delta |
| `spark-python-data-source` | Custom Python data sources for Spark |

Run `./install.sh --list` for the full descriptions.

## Updating

To refresh the skills from upstream, re-copy from a fresh checkout of the
[ai-dev-kit](https://github.com/databricks-solutions/ai-dev-kit) `databricks-skills/`
directory into [`skills/`](skills/), then re-run `./install.sh --force`.

## Source & license

Skills originate from the
[Databricks AI Dev Kit](https://github.com/databricks-solutions/ai-dev-kit) and are
provided under the [Databricks License](https://databricks.com/db-license-source).
