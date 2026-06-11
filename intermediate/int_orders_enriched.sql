/*
  Enriched order-level model.
  Grain: one row per order.
*/

with orders as (

    select *
    from {{ ref('stg_tpch__orders') }}

),

customers as (

    select *
    from {{ ref('stg_tpch__customers') }}

),

nations as (

    select *
    from {{ ref('stg_tpch__nations') }}

),

enriched as (

    select
        orders.order_id,
        orders.customer_id,
        orders.order_status_code,
        orders.order_status,
        orders.order_total_price,
        orders.order_date,
        orders.order_priority,
        orders.clerk_id,
        orders.ship_priority,

        customers.customer_name,
        customers.market_segment,
        customers.account_balance,

        nations.nation_id,
        nations.nation_name,
        nations.region_key,
        nations.region_name,

        year(orders.order_date)    as order_year,
        quarter(orders.order_date) as order_quarter

    from orders

    left join customers
        on orders.customer_id = customers.customer_id

    left join nations
        on customers.nation_id = nations.nation_id

)

select *
from enriched