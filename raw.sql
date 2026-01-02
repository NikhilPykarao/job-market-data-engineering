ALTER DATABASE DE RENAME TO job_market_db;

CREATE SCHEMA raw;
CREATE SCHEMA staging;
CREATE SCHEMA analytics;

CREATE OR REPLACE TABLE job_market_db.raw.job_listings (
    job_id STRING,
    company STRING,
    title STRING,
    salary STRING
);