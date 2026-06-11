/*
  Staging model for TPC-H ORDERS.
  Grain: one row per order.
*/

with source as (

    select *
    from {{ source('tpch', 'orders') }}

),

renamed as (

    select
        O_ORDERKEY        as order_id,
        O_CUSTKEY         as customer_id,
        O_ORDERSTATUS     as order_status_code,

        case O_ORDERSTATUS
            when 'O' then 'Open'
            when 'F' then 'Fulfilled'
            when 'P' then 'In Progress'
            else 'Unknown'
        end               as order_status,

        O_TOTALPRICE      as order_total_price,
        O_ORDERDATE::date as order_date,
        O_ORDERPRIORITY   as order_priority,
        O_CLERK           as clerk_id,
        O_SHIPPRIORITY    as ship_priority,
        O_COMMENT         as order_comment

    from source

)

select *
from renamed
