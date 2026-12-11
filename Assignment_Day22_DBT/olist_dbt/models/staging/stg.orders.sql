with source as (
    select*from{{source('olist_dataset','orders')}}
)

select
    trim(order_id::text) as order_id,
    trim(customer_id::text) as customer_id,
    lower(trim(order_status::text)) as order_status,
    order_purchase_timestamp::timestamp as purchase_at,
    order_approved_at::timestamp as approved_at,
    order_delivered_carrier_date::timestamp as delivered_carrier_at,
    order_delivered_customer_date::timestamp as delivered_customer_at,
    order_estimated_delivery_date::timestamp as estimated_delivery_at
from source
where order_id is not null