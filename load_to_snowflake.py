import pandas as pd
import snowflake.connector

# Read CSV
df = pd.read_csv("job_listings.csv")

# Snowflake connection
conn = snowflake.connector.connect(
    user="YOUR_USER",
    password="YOUR_PASSWORD",
    account="YOUR_ACCOUNT",
    warehouse="DE_WH",
    database="JOB_MARKET_DB",
    schema="RAW"
)

cursor = conn.cursor()

# Insert data into Snowflake
for _, row in df.iterrows():
    cursor.execute(
        """
        INSERT INTO job_listings (job_id, company, title, salary)
        VALUES (%s, %s, %s, %s)
        """,
        (row["job_id"], row["company"], row["title"], row["salary"])
    )

conn.commit()
cursor.close()
conn.close()
