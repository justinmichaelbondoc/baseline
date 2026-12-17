{{ config(materialized='table') }}
-- Only built by step 2 of the test run, to see whether later steps run after a timeout.
select 3 as id
