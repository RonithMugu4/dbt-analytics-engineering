{{ config(materialized='table') }}

select
    coalesce(t.product_category_name_english, p.product_category_name) as category_name,
    sum(i.price)                                                        as total_revenue,
    count(distinct i.order_id)                                          as order_count
from {{ ref('stg_order_items') }} i
left join {{ ref('stg_products') }} p
    on i.product_id = p.product_id
left join {{ source('olist', 'product_category_name_translation') }} t
    on p.product_category_name = t.product_category_name
group by 1
order by 2 desc
limit 10