/*
  Staging model for TPC-H CUSTOMER.
  Grain: one row per customer.
*/

with source as (

    select *
    from {{ source('tpch', 'customer') }}

),

renamed as (

    select
        C_CUSTKEY    as customer_id,
        C_NATIONKEY  as nation_id,
        C_NAME       as customer_name,
        C_ADDRESS    as customer_address,
        C_PHONE      as customer_phone,
        C_ACCTBAL    as account_balance,
        C_MKTSEGMENT as market_segment,
        C_COMMENT    as customer_comment

    from source

)

select *
from renamed