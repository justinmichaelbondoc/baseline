{{ config(materialized='incremental', incremental_strategy='delete+insert', unique_key='id') }}
-- First run: row (1,'init'). With var slow=true: delete id=1 then insert held open 600s.
{% if var('slow', false) %}
select 1 as id, system$wait(600) as w
{% else %}
select 1 as id, 'init' as w
{% endif %}
