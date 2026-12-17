{{ config(materialized='incremental', incremental_strategy='delete+insert', unique_key='id', tmp_relation_type='view') }}
-- First run: row (1,'init'). With var slow=true: delete id=1 runs, then the insert (reading the view) holds open 600s.
{% if var('slow', false) %}
select 1 as id, system$wait(600) as w
{% else %}
select 1 as id, 'init' as w
{% endif %}
