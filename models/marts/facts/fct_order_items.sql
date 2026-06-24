select
    order_id,
    order_item_id,
    customer_id,
    customer_unique_id,
    product_id,
    seller_id,

    order_status,
    cast(order_purchase_timestamp as date) as order_purchase_date,

    price,
    freight_value,
    price + freight_value as total_item_value,

    product_category_name,
    customer_state,
    seller_state

from {{ ref('int_order_items_enriched') }}