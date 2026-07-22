select
    order_id,
    customer_id,
    customer_unique_id,

    customer_city,
    customer_state,

    order_status,

    cast(order_purchase_timestamp as date)
        as order_purchase_date,

    cast(order_delivered_customer_date as date)
        as order_delivered_customer_date,

    cast(order_estimated_delivery_date as date)
        as order_estimated_delivery_date,

    item_count,
    item_revenue,
    freight_value,
    order_value,

    case
        when order_delivered_customer_date is null then null
        else date_diff(
            'day',
            cast(order_purchase_timestamp as date),
            cast(order_delivered_customer_date as date)
        )
    end as delivery_time_days,

    case
        when order_delivered_customer_date is null then null
        else date_diff(
            'day',
            cast(order_estimated_delivery_date as date),
            cast(order_delivered_customer_date as date)
        )
    end as delivery_delay_days,

    case
        when order_delivered_customer_date is null then null
        when order_delivered_customer_date
             <= order_estimated_delivery_date then 1
        else 0
    end as delivered_on_time_flag

from {{ ref('int_orders_enriched') }}