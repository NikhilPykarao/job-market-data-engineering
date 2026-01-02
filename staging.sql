CREATE OR REPLACE TABLE job_market_db.staging.job_listings_clean AS
SELECT
    job_id,
    company,
    title,
    TRY_TO_NUMBER(salary) AS salary,
    ROW_NUMBER() OVER (
        PARTITION BY company, title, salary
        ORDER BY job_id
    ) AS rn
FROM job_market_db.raw.job_listings;

CREATE OR REPLACE TABLE job_market_db.staging.job_listings_dedup AS
SELECT
    job_id,
    company,
    title,
    salary
FROM job_market_db.staging.job_listings_clean
WHERE rn = 1;