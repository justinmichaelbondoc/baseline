{{ config(materialized='incremental', incremental_strategy='append') }}
-- First run builds one row quickly. Later incremental runs hold an INSERT open for 600s,
-- to see whether a timeout leaves partial rows.
{% if is_incremental() %}
select 2 as id, system$wait(600) as w
{% else %}
select 1 as id, 'init' as w
{% endif %}
