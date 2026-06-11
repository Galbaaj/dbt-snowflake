/*
  Customer dimension table.
  Grain: one row per customer.
*/

with customers as (

    select *
    from {{ ref('stg_tpch__customers') }}

),

nations as (

    select *
    from {{ ref('stg_tpch__nations') }}

),

final as (

    select
        {{ dbt_utils.generate_surrogate_key(['customers.customer_id']) }} as customer_sk,

        customers.customer_id,
        customers.customer_name,
        customers.customer_address,
        customers.customer_phone,
        customers.account_balance,
        customers.market_segment,

        nations.nation_name,
        nations.region_key,
        nations.region_name,

        case
            when customers.account_balance >= 8000 then 'PREMIUM'
            when customers.account_balance >= 0    then 'STANDARD'
            else 'REVIEW'
        end as customer_tier

    from customers

    left join nations
        on customers.nation_id = nations.nation_id

)

select *
from final
