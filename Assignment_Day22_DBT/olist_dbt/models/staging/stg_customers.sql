with source as (
    select * from {{ source('olist_dataset', 'customers')}}
)

select
    trim(customer_id::text) as customer_id,
    trim(customer_unique_id::text) as customer_unique_id,
    trim(customer_zip_code_prefix::text) as zip_code_prefix,
    trim(customer_city::text) as city,
    trim(customer_state::text) as state
from source
where customer_id is not null