{{ config(materialized='incremental', incremental_strategy='merge', unique_key='id') }}
-- With var slow=true: MERGE source holds open 600s, would update w if it completed.
{% if var('slow', false) %}
select 1 as id, system$wait(600) as w
{% else %}
select 1 as id, 'init' as w
{% endif %}
