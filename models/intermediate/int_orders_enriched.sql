with order_items_aggregated as (

    select
        order_id,
        count(*) as item_count,
        sum(price) as item_revenue,
        sum(freight_value) as freight_value,
        sum(price + freight_value) as order_value

    from {{ ref('stg_order_items') }}

    group by order_id

)

select
    o.order_id,
    o.customer_id,
    c.customer_unique_id,
    c.customer_city,
    c.customer_state,

    o.order_status,
    o.order_purchase_timestamp,
    o.order_approved_at,
    o.order_delivered_carrier_date,
    o.order_delivered_customer_date,
    o.order_estimated_delivery_date,

    oi.item_count,
    oi.item_revenue,
    oi.freight_value,
    oi.order_value

from {{ ref('stg_orders') }} as o

left join {{ ref('stg_customers') }} as c
    on o.customer_id = c.customer_id

left join order_items_aggregated as oi
    on o.order_id = oi.order_id