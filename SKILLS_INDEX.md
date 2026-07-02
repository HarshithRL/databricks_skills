# Skills Index

This repository vendors **36 skills** from the [Databricks AI Dev Kit](https://github.com/databricks-solutions/ai-dev-kit) — everything needed to teach an AI coding assistant Databricks patterns and best practices.

Each skill is a `SKILL.md` file (plus supporting reference docs) following the [Agent Skills](https://code.claude.com/docs/en/skills) format understood by Claude Code, Cursor, Codex, Gemini CLI, and other AI coding tools.

## AI & Agents

- **[`databricks-ai-functions`](skills/databricks-ai-functions/SKILL.md)** — Use Databricks built-in AI Functions (ai_classify, ai_extract, ai_summarize, ai_mask, ai_translate, ai_fix_grammar, ai_gen, ai_analyze_sentiment, ai_similarity, ai_parse_document, ai_query, ai_forecast) to add AI capabilities directly to SQL and PySpark pipelines without managing model endpoints.
- **[`databricks-agent-bricks`](skills/databricks-agent-bricks/SKILL.md)** — Create and manage Databricks Agent Bricks: Knowledge Assistants (KA) for document Q&A, Genie Spaces for SQL exploration, and Supervisor Agents (MAS) for multi-agent orchestration.
- **[`databricks-genie`](skills/databricks-genie/SKILL.md)** — Create and query Databricks Genie Spaces for natural language SQL exploration.
- **[`databricks-model-serving`](skills/databricks-model-serving/SKILL.md)** — Deploy and query Databricks Model Serving endpoints.
- **[`databricks-mlflow-evaluation`](skills/databricks-mlflow-evaluation/SKILL.md)** — MLflow 3 GenAI agent evaluation.
- **[`databricks-unstructured-pdf-generation`](skills/databricks-unstructured-pdf-generation/SKILL.md)** — Generate PDF documents from HTML and upload to Unity Catalog volumes.
- **[`databricks-vector-search`](skills/databricks-vector-search/SKILL.md)** — Patterns for Databricks Vector Search: create endpoints and indexes, query with filters, manage embeddings.

## MLflow (from mlflow/skills)

- **[`agent-evaluation`](skills/agent-evaluation/SKILL.md)** — Use this when you need to EVALUATE OR IMPROVE or OPTIMIZE an existing LLM agent's output quality - including improving tool selection accuracy, answer quality, reducing costs, or fixing issues where the agent gives wrong/incomplete responses.
- **[`analyze-mlflow-chat-session`](skills/analyze-mlflow-chat-session/SKILL.md)** — Analyzes an MLflow session — a sequence of traces from a multi-turn chat conversation or interaction.
- **[`analyze-mlflow-trace`](skills/analyze-mlflow-trace/SKILL.md)** — Analyzes a single MLflow trace to answer a user query about it.
- **[`instrumenting-with-mlflow-tracing`](skills/instrumenting-with-mlflow-tracing/SKILL.md)** — Instruments Python and TypeScript code with MLflow Tracing for observability.
- **[`mlflow-onboarding`](skills/mlflow-onboarding/SKILL.md)** — Onboards users to MLflow by determining their use case (GenAI agents/apps or traditional ML/deep learning) and guiding them through relevant quickstart tutorials and initial integration.
- **[`querying-mlflow-metrics`](skills/querying-mlflow-metrics/SKILL.md)** — Fetches aggregated trace metrics (token usage, latency, trace counts, quality evaluations) from MLflow tracking servers.
- **[`retrieving-mlflow-traces`](skills/retrieving-mlflow-traces/SKILL.md)** — Retrieves MLflow traces using CLI or Python API.
- **[`searching-mlflow-docs`](skills/searching-mlflow-docs/SKILL.md)** — Searches and retrieves MLflow documentation from the official docs site.

## Analytics & Dashboards

- **[`databricks-aibi-dashboards`](skills/databricks-aibi-dashboards/SKILL.md)** — Create Databricks AI/BI dashboards.
- **[`databricks-unity-catalog`](skills/databricks-unity-catalog/SKILL.md)** — Unity Catalog system tables and volumes.
- **[`databricks-metric-views`](skills/databricks-metric-views/SKILL.md)** — Unity Catalog metric views: define, create, query, and manage governed business metrics in YAML.
- **[`databricks-dbsql`](skills/databricks-dbsql/SKILL.md)** — Databricks SQL (DBSQL) advanced features and SQL warehouse capabilities.

## Data Engineering

- **[`databricks-iceberg`](skills/databricks-iceberg/SKILL.md)** — Apache Iceberg tables on Databricks — Managed Iceberg tables, External Iceberg Reads (fka Uniform), Compatibility Mode, Iceberg REST Catalog (IRC), Iceberg v3, Snowflake interop, PyIceberg, OSS Spark, external engine access and credential vending.
- **[`databricks-spark-declarative-pipelines`](skills/databricks-spark-declarative-pipelines/SKILL.md)** — Creates, configures, and updates Databricks Lakeflow Spark Declarative Pipelines (SDP/LDP) using serverless compute.
- **[`databricks-spark-structured-streaming`](skills/databricks-spark-structured-streaming/SKILL.md)** — Comprehensive guide to Spark Structured Streaming for production workloads.
- **[`databricks-jobs`](skills/databricks-jobs/SKILL.md)** — Use this skill proactively for ANY Databricks Jobs task - creating, listing, running, updating, or deleting jobs.
- **[`databricks-synthetic-data-gen`](skills/databricks-synthetic-data-gen/SKILL.md)** — Generate realistic synthetic data using Spark + Faker (strongly recommended).
- **[`databricks-zerobus-ingest`](skills/databricks-zerobus-ingest/SKILL.md)** — Build Zerobus Ingest clients for near real-time data ingestion into Databricks Delta tables via gRPC.
- **[`spark-python-data-source`](skills/spark-python-data-source/SKILL.md)** — Build custom Python data sources for Apache Spark using the PySpark DataSource API — batch and streaming readers/writers for external systems.

## Development & Deployment

- **[`databricks-bundles`](skills/databricks-bundles/SKILL.md)** — Create and configure Declarative Automation Bundles (formerly Asset Bundles) with best practices for multi-environment deployments (CICD).
- **[`databricks-apps-python`](skills/databricks-apps-python/SKILL.md)** — Builds Databricks applications.
- **[`databricks-python-sdk`](skills/databricks-python-sdk/SKILL.md)** — Databricks development guidance including Python SDK, Databricks Connect, CLI, and REST API.
- **[`databricks-config`](skills/databricks-config/SKILL.md)** — Manage Databricks workspace connections: check current workspace, switch profiles, list available workspaces, or authenticate to a new workspace.
- **[`databricks-lakebase-provisioned`](skills/databricks-lakebase-provisioned/SKILL.md)** — Patterns and best practices for Lakebase Provisioned (Databricks managed PostgreSQL) for OLTP workloads.
- **[`databricks-lakebase-autoscale`](skills/databricks-lakebase-autoscale/SKILL.md)** — Patterns and best practices for Lakebase Autoscaling (next-gen managed PostgreSQL).

## Agent Skills (from databricks/databricks-agent-skills)

- **[`databricks`](skills/databricks/SKILL.md)** — Databricks CLI operations and the parent/entry-point skill for all Databricks work: authentication, profile selection, data exploration, bundles, and Genie natural-language data Q&A.
- **[`databricks-apps`](skills/databricks-apps/SKILL.md)** — Build apps on Databricks Apps platform.
- **[`databricks-lakebase`](skills/databricks-lakebase/SKILL.md)** — Databricks Lakebase Postgres: projects, scaling, connectivity, Lakebase synced tables, and Data API.

## Reference

- **[`databricks-docs`](skills/databricks-docs/SKILL.md)** — Databricks documentation reference via llms.txt index.

