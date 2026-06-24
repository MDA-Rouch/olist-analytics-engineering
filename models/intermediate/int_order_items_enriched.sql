select
    oi.order_id,
    oi.order_item_id,
    o.customer_id,
    oi.product_id,
    oi.seller_id,

    o.order_status,
    o.order_purchase_timestamp,
    oi.shipping_limit_date,

    oi.price,
    oi.freight_value,

    p.product_category_name,

    c.customer_city,
    c.customer_state,
    c.customer_unique_id,

    s.seller_city,
    s.seller_state

from {{ ref('stg_order_items') }} as oi

left join {{ ref('stg_orders') }} as o
    on oi.order_id = o.order_id

left join {{ ref('stg_products') }} as p
    on oi.product_id = p.product_id

left join {{ ref('stg_customers') }} as c
    on o.customer_id = c.customer_id

left join {{ ref('stg_sellers') }} as s
    on oi.seller_id = s.seller_id