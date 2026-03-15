{{ config(materialized='view') }}

select
    customer_id,
    customer_unique_id,
    customer_city,
    customer_state
from {{ source('olist', 'olist_customers_dataset') }}
where customer_id is not null