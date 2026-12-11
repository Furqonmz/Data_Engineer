with source as (
    select * from {{ source('olist_dataset', 'order_items')}}
)

select
    trim(order_id::text) as order_id,
    order_item_id::integer as order_item_id,
    trim(product_id::text) as product_id,
    trim(seller_id::text) as seller_id,
    shipping_limit_date::timestamp as shipping_limit_at,
    price::numeric(12,2) as item_price,
    freight_value::numeric(12,2) as freight_value
from source
where order_id is not null