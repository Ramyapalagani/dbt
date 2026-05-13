{% macro log_dbt_results(results) %}
 
   {% for res in results %}
 
       INSERT INTO RAW_DATA_DB.ADMIN_log.DBT_MODEL_RESULTS
       (
           invocation_id,
           environment,
           database_name,
           schema_name,
           model_name,
           resource_type,
           status,
           execution_time_seconds,
           completed_at
       )
       VALUES
       (
           '{{ invocation_id }}',
           '{{ target.name }}',
           '{{ target.database }}',
           '{{ target.schema }}',
           '{{ res.node.name }}',
           '{{ res.node.resource_type }}',
           '{{ res.status }}',
           {{ res.execution_time }},
           CURRENT_TIMESTAMP
       );
 
   {% endfor %}
 
{% endmacro %}