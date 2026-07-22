CREATE CATALOG IF NOT EXISTS retail_dev
COMMENT 'Development catalog for the Retail Lakehouse project';

CREATE CATALOG IF NOT EXISTS retail_prod
COMMENT 'Production catalog for the Retail Lakehouse project';

-- =========================================================
-- DEV schemas
-- =========================================================

CREATE SCHEMA IF NOT EXISTS retail_dev.landing
COMMENT 'Landing area for source files and unprocessed source data';

CREATE SCHEMA IF NOT EXISTS retail_dev.bronze
COMMENT 'Raw ingested Delta tables';

CREATE SCHEMA IF NOT EXISTS retail_dev.silver
COMMENT 'Cleaned, standardized and deduplicated Delta tables';

CREATE SCHEMA IF NOT EXISTS retail_dev.gold
COMMENT 'Business-ready dimensions, facts and aggregates';

CREATE SCHEMA IF NOT EXISTS retail_dev.control
COMMENT 'Pipeline configuration, audit, watermark and error tables';


-- =========================================================
-- PROD schemas
-- =========================================================

CREATE SCHEMA IF NOT EXISTS retail_prod.landing
COMMENT 'Landing area for source files and unprocessed source data';

CREATE SCHEMA IF NOT EXISTS retail_prod.bronze
COMMENT 'Raw ingested Delta tables';

CREATE SCHEMA IF NOT EXISTS retail_prod.silver
COMMENT 'Cleaned, standardized and deduplicated Delta tables';

CREATE SCHEMA IF NOT EXISTS retail_prod.gold
COMMENT 'Business-ready dimensions, facts and aggregates';

CREATE SCHEMA IF NOT EXISTS retail_prod.control
COMMENT 'Pipeline configuration, audit, watermark and error tables';

CREATE VOLUME IF NOT EXISTS retail_dev.landing.source_files
COMMENT 'Development landing volume for incoming source files';

CREATE VOLUME IF NOT EXISTS retail_prod.landing.source_files
COMMENT 'Production landing volume for incoming source files';
