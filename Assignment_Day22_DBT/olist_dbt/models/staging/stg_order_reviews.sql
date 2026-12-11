with source as (
    select*from{{source('olist_dataset', 'order_reviews')}}
)

select
    trim(review_id::text) as review_id,
    trim(order_id::text) as order_id,
    review_score::integer as review_score,
    nullif(trim(review_comment_title::text), '') as review_comment_title,
    nullif(trim(review_comment_message::text), '') as review_comment_message,
    review_creation_date::timestamp as review_creation_at,
    review_answer_timestamp::timestamp as review_answer_at
from source
where review_id is not null