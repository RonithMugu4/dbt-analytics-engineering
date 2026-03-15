{{ config(materialized='view') }}

select
    order_id,
    payment_type,
    cast(payment_value as decimal(10,2))        as payment_value
from {{ source('olist', 'olist_order_payments_dataset') }}
where order_id is not null