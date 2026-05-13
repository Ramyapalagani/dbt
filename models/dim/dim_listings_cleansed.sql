with src_listings as (
select
    listing_id,
    listing_name,
    room_type,
    case when minimum_nights = 0 then 1 else minimum_nights end as minimum_nights,
    host_id,
    replace(PRICE_STR, '$')::number(10, 2) as price,
    created_at,
    updated_at
from {{ ref("src_listings") }}
 )
select
*
from src_listings