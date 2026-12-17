{{ config(materialized='table') }}
-- Second long-running statement, in parallel with repro_timeout_hold.
select system$wait(600) as waited
