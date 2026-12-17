{{ config(materialized='table') }}
-- Depends on the stuck model, to see how dependents are reported after a timeout.
select * from {{ ref('repro_timeout_hold') }}
