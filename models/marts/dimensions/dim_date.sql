with date_spine as (

    select *
    from generate_series(
        (select min(cast(order_purchase_timestamp as date)) from {{ ref('stg_orders') }}),
        (select max(cast(order_purchase_timestamp as date)) from {{ ref('stg_orders') }}),
        interval 1 day
    ) as t(date_day)

)

select
    cast(date_day as date) as date_day,
    year(date_day) as year,
    quarter(date_day) as quarter,
    month(date_day) as month,
    monthname(date_day) as month_name,
    strftime(date_day, '%Y-%m') as year_month,
    week(date_day) as week,
    day(date_day) as day_of_month,
    dayname(date_day) as day_name
from date_spine