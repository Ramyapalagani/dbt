{% snapshot scd_raw_hosts %}
   {{
       config(
           target_schema="DEV",
           strategy="timestamp",
           unique_key="id",
           updated_at="updated_at",
           post_hook="UPDATE {{ this }} SET dbt_valid_from = '1900-01-01 00:00:00' "
       )
   }}
   select *
   from {{source('raw_data','hosts')}}
{% endsnapshot %}