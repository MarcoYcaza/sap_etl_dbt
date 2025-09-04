from snowflake.snowpark.functions import col, abs as sf_abs

def model(dbt, session):
    df = dbt.ref("fct_gl_postings")    # upstream model name, not the table name
    out = df.withColumn("ABS_AMOUNT", sf_abs(col("AMOUNT")))
    return out
