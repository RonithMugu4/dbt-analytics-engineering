{{ config(materialized='table') }}

select
    date_trunc('month', o.order_purchased_at)   as order_month,
    avg(p.payment_value)                        as avg_order_value,
    count(distinct o.order_id)                  as order_count
from {{ ref('int_orders_with_customers') }} o
left join {{ ref('stg_order_payments') }} p
    on o.order_id = p.order_id
where o.order_status = 'delivered'
group by 1
order by 1