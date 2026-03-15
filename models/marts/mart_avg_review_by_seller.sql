{{ config(materialized='table') }}

select
    i.seller_id,
    s.seller_city,
    s.seller_state,
    avg(r.review_score)                         as avg_review_score,
    count(distinct i.order_id)                  as total_orders
from {{ ref('stg_order_items') }} i
left join {{ ref('stg_order_reviews') }} r
    on i.order_id = r.order_id
left join {{ ref('stg_sellers') }} s
    on i.seller_id = s.seller_id
group by 1, 2, 3
order by 4 desc