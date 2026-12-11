with source as (
    select*from{{source('olist_dataset', 'category_name_translation')}}
)

select
    lower(trim(product_category_name::text)) as product_category_pt,
    lower(trim(product_category_name_english::text)) as product_category_en
from source
where product_category_name is not null