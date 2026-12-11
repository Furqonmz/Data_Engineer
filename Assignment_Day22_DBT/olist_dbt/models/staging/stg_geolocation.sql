with source as (
    select * from {{ source('olist_dataset', 'geolocation')}}
)

select
    trim(geolocation_zip_code_prefix::text) as zip_code_prefix,
    grolocation_lat::double precision as latitude,
    grolocation_lng::double precision as longitude,
    initcap(trim(geolocation_city::text)) as city,
    upper(trim(geolocation_state::text)) as state
from source
where geolocation_zip_code_prefix is not null