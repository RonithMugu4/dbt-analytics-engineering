{{ config(materialized='table') }}

select
    order_status,
    count(distinct order_id)                    as order_count
from {{ ref('int_orders_with_customers') }}
group by 1
order by 2 desc