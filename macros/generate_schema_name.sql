{% macro generate_schema_name(custom_schema_name, node) -%}
    {%- set base = target.schema | replace('dbt_cloud_pr_', 'ci_pr_') -%}
    {%- if custom_schema_name is none -%}
        {{ base }}
    {%- else -%}
        {{ base }}_{{ custom_schema_name | trim }}
    {%- endif -%}
{%- endmacro %}
