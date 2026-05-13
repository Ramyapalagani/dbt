{{
 config(
 materialized = 'incremental',
 on_schema_change = 'sync_all_columns'
 )
}}
 
SELECT
LISTING_ID,
REVIEW_DATE,
REVIEWER_NAME,
REVIEW_TEXT,
NULL AS NEW_COLUMN,
NULL AS NEW_COLUMN_2 
FROM {{ ref('src_reviews') }}
 
{{incremental_filter('review_date')}}