with source as(
    select*from{{source('olist_dataset', 'products')}}
)

select
    trim(product_id::text) as product_id,
    lower(trim(product_category_name::text)) as category_name_pt,
    coalesce(product_name_lenght::integer, 0) as product_name_length,
    coalesce(product_description_lenght::integer, 0) as product_description_length,
    coalesce(product_photos_qty::integer, 0) as product_photos_qty,
    product_weight_g::numeric(12,2) as weight_g,
    product_length_cm::numeric(12,2) as length_cm,
    product_height_cm::numeric(12,2) as height_cm,
    product_width_cm::numeric(12,2) as width_cm
from source
where product_id is not null