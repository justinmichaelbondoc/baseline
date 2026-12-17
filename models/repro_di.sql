{{ config(
    materialized='incremental',
    incremental_strategy='delete+insert',
    unique_key='id',
    post_hook="{% if var('slow', false) %}select system$wait(600){% endif %}"
) }}
-- First run: row (1,'init'). With var slow=true: delete id=1 and insert (1,'new') run fast,
-- then a post-hook (inside the open transaction, before commit) holds 600s.
{% if var('slow', false) %}
select 1 as id, 'new' as w
{% else %}
select 1 as id, 'init' as w
{% endif %}
