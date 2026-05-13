{{
 config(
 materialized = 'incremental'
 )
}}
 
SELECT
LISTING_ID,
REVIEW_DATE,
REVIEWER_NAME,
REVIEW_TEXT,
REVIEW_SENTIMENT
FROM {{ ref('src_reviews') }}
 
{{incremental_filter('review_date')}}