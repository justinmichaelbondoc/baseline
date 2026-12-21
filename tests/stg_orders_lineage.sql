-- Dummy test for lineage selection; intentionally returns no failing rows.
select
    order_id
from {{ ref('stg_orders') }}
where false
