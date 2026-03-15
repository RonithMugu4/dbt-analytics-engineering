{{ config(materialized='table') }}

with customer_order_counts as (
    select
        customer_id,
        count(distinct order_id)                as total_orders
    from {{ ref('int_orders_with_customers') }}
    where order_status = 'delivered'
    group by 1
)

select
    count(*)                                    as total_customers,
    sum(case when total_orders > 1 then 1 else 0 end) as repeat_customers,
    round(
        sum(case when total_orders > 1 then 1 else 0 end) * 100.0 / count(*), 2
    )                                           as repeat_purchase_rate_pct
from customer_order_counts