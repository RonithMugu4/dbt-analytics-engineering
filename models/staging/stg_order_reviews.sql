{{ config(materialized='view') }}

select
    review_id,
    order_id,
    cast(review_score as integer)               as review_score
from {{ source('olist', 'olist_order_reviews_dataset') }}
where order_id is not null