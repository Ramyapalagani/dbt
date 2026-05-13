{% snapshot scd_raw_hosts_check %}
   {{
       config(
           target_schema="DEV",
           strategy="check",
           unique_key="id",
           check_cols = "all",
           pre_hook =  "UPDATE {{ this }} SET dbt_valid_from = '1900-01-01 00:00:00' "
       )
   }}
   select *
   from {{source('raw_data','hosts')}}
{% endsnapshot %}