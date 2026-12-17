{{ config(
    materialized='table',
    post_hook=[
        "{% if var('txn', false) %}begin{% endif %}",
        "{% if var('txn', false) %}delete from cse_sandbox_database.PROD_JBONDOC_STATE.repro_di where id = 1{% endif %}",
        "{% if var('txn', false) %}select system$wait(600){% endif %}",
        "{% if var('txn', false) %}insert into cse_sandbox_database.PROD_JBONDOC_STATE.repro_di (id, w) values (1, 'partial'){% endif %}",
        "{% if var('txn', false) %}commit{% endif %}"
    ]
) }}
-- Trigger model. With var txn=true, post-hooks open an explicit transaction on the target repro_di:
-- delete, then a long wait, then insert + commit. A timeout during the wait interrupts the gap between delete and insert.
select 1 as id
