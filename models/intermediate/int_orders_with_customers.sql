{{ config(materialized='view') }}

select
    o.order_id,
    o.customer_id,
    o.order_status,
    o.order_purchased_at,
    o.order_delivered_at,
    o.order_estimated_delivery_at,
    c.customer_city,
    c.customer_state,
    -- calculate actual delivery days
    datediff('day', o.order_purchased_at, o.order_delivered_at) as delivery_days,
    -- calculate estimated delivery days
    datediff('day', o.order_purchased_at, o.order_estimated_delivery_at) as estimated_delivery_days
from {{ ref('stg_orders') }} o
left join {{ ref('stg_customers') }} c
    on o.customer_id = c.customer_id