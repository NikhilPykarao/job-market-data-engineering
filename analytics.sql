CREATE OR REPLACE TABLE job_market_db.analytics.fact_jobs AS
SELECT
    job_id,
    company,
    title,
    salary
FROM job_market_db.staging.job_listings_dedup;

--Create DIMENSION Tables

--Company Dimension
CREATE OR REPLACE TABLE job_market_db.analytics.dim_company AS
SELECT DISTINCT
    company
FROM job_market_db.staging.job_listings_dedup;

--Job Title Dimension
CREATE OR REPLACE TABLE job_market_db.analytics.dim_title AS
SELECT DISTINCT
    title
FROM job_market_db.staging.job_listings_dedup;

--Business Analytics Queries
SELECT company, COUNT(*) AS job_count
FROM job_market_db.analytics.fact_jobs
GROUP BY company
ORDER BY job_count DESC;

--Average Salary per Role
SELECT title, AVG(salary) AS avg_salary
FROM job_market_db.analytics.fact_jobs
GROUP BY title
ORDER BY avg_salary DESC;

--Duplicate Job Detection
SELECT company, title, salary, COUNT(*) AS duplicates
FROM job_market_db.analytics.fact_jobs
GROUP BY company, title, salary
HAVING COUNT(*) > 1;