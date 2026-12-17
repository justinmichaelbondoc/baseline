{{ config(materialized='table') }}
select * from {{ ref('repro_boom') }}
