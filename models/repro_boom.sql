{{ config(materialized='table') }}
-- Fails fast, to see how a normal Error run reports dependents.
select 1/0 as x
