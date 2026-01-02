## Ingestion
- Data ingestion is implemented using Python.
- The ingestion script reads CSV job listings data and loads it into Snowflake RAW tables.
- Credentials are managed securely using environment variables and are not committed to source control.


# Job Market Data Engineering Pipeline

## Tech Stack
- Python
- SQL
- Snowflake
- Google Colab

## Project Overview
This project demonstrates an end-to-end data engineering pipeline built using Python, SQL, and Snowflake.
The pipeline ingests raw job listings data, cleans and deduplicates it using SQL, and prepares analytics-ready
tables following the Medallion Architecture (RAW, STAGING, ANALYTICS).

## Architecture
RAW → STAGING → ANALYTICS

## Key Features
- Python-based data ingestion into Snowflake
- SQL transformations using window functions
- Deduplication of job records
- Analytics queries for business insights

## How to Run
1. Create Snowflake database and schemas
2. Run Python ingestion script
3. Execute SQL scripts in order (raw → staging → analytics)
