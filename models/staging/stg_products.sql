{{ config(materialized='view') }}

select
    product_id,
    product_category_name
from {{ source('olist', 'olist_products_dataset') }}
where product_id is not null