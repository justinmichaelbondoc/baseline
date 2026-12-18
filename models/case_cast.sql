SELECT
    CASE WHEN raw_id IS NOT NULL THEN 1 ELSE 0 END::BOOLEAN AS has_id,
    CASE
        WHEN raw_status = 'active' THEN 'A'
        ELSE 'I'
    END::VARCHAR AS status_code
FROM example_table