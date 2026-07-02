# Databricks Skills

This repository contains the complete [Databricks AI Dev Kit](https://github.com/databricks-solutions/ai-dev-kit) installed globally for Cursor IDE.

## What's Installed

All **36 Databricks and MLflow skills** are installed at the global level in `~/.cursor/skills/` and also included in this repo under `.cursor/skills/`.

The **Databricks MCP Server** is installed at `~/.ai-dev-kit/` providing 75+ executable tools.

## Skills Included

### Databricks Skills (25)

| Skill | Description |
|-------|-------------|
| `databricks-config` | Profile authentication setup |
| `databricks-docs` | Documentation reference via llms.txt |
| `databricks-python-sdk` | Databricks Python SDK, Connect, and REST API |
| `databricks-unity-catalog` | System tables for lineage, audit, billing |
| `databricks-spark-declarative-pipelines` | Spark Declarative Pipelines (SDP/LDP/DLT) |
| `databricks-spark-structured-streaming` | Spark Structured Streaming patterns |
| `databricks-jobs` | Databricks Lakeflow Jobs - workflow orchestration |
| `databricks-bundles` | Databricks Asset Bundles - deployment |
| `databricks-dbsql` | SQL scripting, MVs, geospatial, AI functions |
| `databricks-iceberg` | Apache Iceberg - managed tables, UniForm, IRC |
| `databricks-zerobus-ingest` | Zerobus Ingest - gRPC data ingestion |
| `spark-python-data-source` | Spark custom Python data sources |
| `databricks-metric-views` | Unity Catalog Metric Views |
| `databricks-aibi-dashboards` | AI/BI Dashboards creation and management |
| `databricks-genie` | Genie Spaces - natural language SQL |
| `databricks-agent-bricks` | Knowledge Assistants, Supervisor Agents |
| `databricks-ai-functions` | Built-in AI Functions, doc processing, RAG |
| `databricks-vector-search` | Vector Search endpoints and RAG |
| `databricks-model-serving` | Deploy MLflow models and AI agents |
| `databricks-mlflow-evaluation` | MLflow evaluation and trace analysis |
| `databricks-synthetic-data-gen` | Synthetic test data generation |
| `databricks-unstructured-pdf-generation` | Generate synthetic PDFs for RAG |
| `databricks-apps-python` | Databricks Apps with AppKit, Dash, Streamlit |
| `databricks-lakebase-autoscale` | Managed PostgreSQL with autoscaling |
| `databricks-lakebase-provisioned` | Lakebase data connections and reverse ETL |

### MLflow Skills (8)

| Skill | Description |
|-------|-------------|
| `agent-evaluation` | End-to-end agent evaluation workflow |
| `analyze-mlflow-chat-session` | Debug multi-turn conversations |
| `analyze-mlflow-trace` | Debug traces, spans, and assessments |
| `instrumenting-with-mlflow-tracing` | Add MLflow tracing to Python/TypeScript |
| `mlflow-onboarding` | MLflow setup guide for new users |
| `querying-mlflow-metrics` | Aggregated metrics and time-series analysis |
| `retrieving-mlflow-traces` | Trace search and filtering |
| `searching-mlflow-docs` | Search MLflow documentation |

### Agent Skills (3)

| Skill | Description |
|-------|-------------|
| `databricks` | CLI auth, Unity Catalog, data exploration |
| `databricks-apps` | AppKit + all frameworks |
| `databricks-lakebase` | Lakebase OLTP patterns |

## MCP Server

The MCP server is configured in `.cursor/mcp.json` and globally in `~/.cursor/mcp.json`.

### Prerequisites

1. **Authenticate with Databricks CLI**:
   ```bash
   # Install Databricks CLI (already installed at ~/bin/databricks)
   databricks configure --profile DEFAULT
   ```

2. **Set workspace URL and token** when prompted.

### MCP Server Location

- Installation: `~/.ai-dev-kit/`
- Python venv: `~/.ai-dev-kit/.venv/`
- Server script: `~/.ai-dev-kit/repo/databricks-mcp-server/run_server.py`

## Usage in Cursor

Skills are automatically available in Cursor. When working on Databricks projects:

1. The AI assistant has access to all 36 skill files
2. The MCP server provides 75+ live Databricks tools (requires auth)
3. Use `@skills` or reference specific skills in your prompts

## Updating

To update to the latest version:

```bash
bash <(curl -sL https://raw.githubusercontent.com/databricks-solutions/ai-dev-kit/main/install.sh) --global --force --silent --tools cursor --skills-profile all
```

## Source

[databricks-solutions/ai-dev-kit](https://github.com/databricks-solutions/ai-dev-kit) v0.1.12
