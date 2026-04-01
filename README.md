Real-Time Retail Lakehouse: Inventory Drift & Trending Intelligence
==================================================================

Primary stack (trial-friendly):
- Kafka, Spark (Structured Streaming), S3 (LocalStack), Delta Lake
- Snowflake (trial), dbt Core, Airflow

What this solves
- Detects demand spikes (trending products) within minutes and flags low-stock risk to prevent stockouts.
- Normalizes multi-currency revenue (FX) for accurate KPIs.

Service endpoints (after `make up` from this folder)
- Airflow Web UI: http://localhost:8088
- Spark Master UI: http://localhost:8080
- Kafka Broker: localhost:9092
- LocalStack S3: http://localhost:4566

Quickstart
1) Requirements: Docker Desktop, Make, Python 3.10+
2) From this directory:
   - `make up`
3) Verify:
   - Airflow UI reachable at :8088 (admin/admin)
   - Spark UI at :8080
   - LocalStack S3 at :4566 (via awslocal)

Execution plan (10 days)
Day 1: Repo + Infra scaffold (this)
Day 2: Ingestion (REST pulls, Kafka producers) → S3 Bronze
Day 3: Bronze→Silver streaming skeleton (schema, checkpoints, watermark)
Day 4: Enrichment, dedupe, idempotent Delta MERGE to Silver
Day 5: Killer feature: real-time alerting (Spark→Kafka alerts→Delta→Snowflake DDL)
Day 6: Snowflake stages + COPY, dbt init
Day 7: Dimensional models (SCD2), facts, marts, tests
Day 8: Airflow DAGs + SLAs, retries, alerts
Day 9: Performance tuning + DQ gate with quarantine
Day 10: Observability, docs, screenshots, resume bullets

Notes
- Use Snowflake trial for the warehouse.
- Use LocalStack S3 locally; swap to AWS S3 later without code changes.
- Choose one Snowflake load path (COPY is primary; Snowpipe optional).

