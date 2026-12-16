{{ config(materialized='table') }}

-- Holds one Snowflake statement open for 600s to test what a Run timeout does to an in-flight statement.
select system$wait(600) as waited
