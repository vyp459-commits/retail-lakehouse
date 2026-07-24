-- Migration: V002
-- Purpose: Create metadata-driven ingestion control tables
-- Project: Retail Lakehouse

-- =========================================================
-- DEV control tables
-- =========================================================

CREATE TABLE IF NOT EXISTS retail_dev.control.pipeline_run (
    pipeline_run_id STRING,
    environment STRING,
    source_id STRING,
    endpoint_id STRING,
    target_table STRING,
    load_type STRING,
    run_status STRING,
    started_at TIMESTAMP,
    completed_at TIMESTAMP,
    rows_read BIGINT,
    rows_written BIGINT,
    error_message STRING,
    git_commit STRING,
    created_at TIMESTAMP
)
USING DELTA
COMMENT 'Execution-level audit records for metadata-driven pipelines';

CREATE TABLE IF NOT EXISTS retail_dev.control.pipeline_watermark (
    source_id STRING,
    endpoint_id STRING,
    watermark_column STRING,
    watermark_value STRING,
    updated_at TIMESTAMP,
    pipeline_run_id STRING
)
USING DELTA
COMMENT 'Incremental ingestion watermark values';

CREATE TABLE IF NOT EXISTS retail_dev.control.pipeline_error (
    pipeline_run_id STRING,
    source_id STRING,
    endpoint_id STRING,
    error_type STRING,
    error_message STRING,
    error_details STRING,
    occurred_at TIMESTAMP
)
USING DELTA
COMMENT 'Detailed pipeline errors';


-- =========================================================
-- PROD control tables
-- =========================================================

CREATE TABLE IF NOT EXISTS retail_prod.control.pipeline_run
LIKE retail_dev.control.pipeline_run;

CREATE TABLE IF NOT EXISTS retail_prod.control.pipeline_watermark
LIKE retail_dev.control.pipeline_watermark;

CREATE TABLE IF NOT EXISTS retail_prod.control.pipeline_error
LIKE retail_dev.control.pipeline_error;