{{ config(materialized='table') }}
-- Table rebuild over an existing table. With var slow=true the CTAS holds open 600s.
{% if var('slow', false) %}
select 2 as id, system$wait(600) as w
{% else %}
select 1 as id, 'init' as w
{% endif %}
