with source as (
    select*from{{source('olist_dataset','sellers')}}
)

select
    trim(seller_id::text) as seller_id,
    trim(seller_zip_code_prefix::text) as zip_code_prefix,
    initcap(trim(seller_city::text)) as city,
    upper(trim(seller_state::text)) as state
from source
where seller_id is not null