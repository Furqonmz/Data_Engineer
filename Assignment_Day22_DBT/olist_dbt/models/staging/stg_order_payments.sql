with source as (
    select * from {{ source('olist_dataset', 'order_payments')}}
)

select
    trim(order_id::text) as order_id,
    payment_sequential::integer as payment_sequential,
    lower(trim(payment_type::text)) as payment_type,
    payment_installments::integer as payment_installments,
    payment_value::numeric(12,2) as payment_value
from source
where order_id is not null