/*
  Order-level fact table.
  Grain: one row per order.
*/

{{
    config(
        materialized = 'incremental',
        unique_key = 'order_id',
        on_schema_change = 'sync_all_columns'
    )
}}

with orders as (

    select *
    from {{ ref('int_orders_enriched') }}

),

lineitem_summary as (

    select
        order_id,
        count(*)       as lineitem_count,
        sum(quantity)  as total_quantity,
        sum(net_price) as net_revenue

    from {{ ref('stg_tpch__lineitems') }}

    group by order_id

),

final as (

    select
        {{ dbt_utils.generate_surrogate_key(['orders.order_id']) }} as order_sk,

        orders.order_id,
        orders.customer_id,
        orders.customer_name,
        orders.market_segment,
        orders.nation_name,
        orders.region_name,
        orders.order_status,
        orders.order_total_price,
        orders.order_date,
        orders.order_year,
        orders.order_quarter,

        coalesce(lineitem_summary.lineitem_count, 0) as lineitem_count,
        coalesce(lineitem_summary.total_quantity, 0) as total_quantity,
        coalesce(lineitem_summary.net_revenue, 0)    as net_revenue

    from orders

    left join lineitem_summary
        on orders.order_id = lineitem_summary.order_id

)

select *
from final

{% if is_incremental() %}

where order_date > (
    select coalesce(max(order_date), '1900-01-01'::date)
    from {{ this }}
)

{% endif %}