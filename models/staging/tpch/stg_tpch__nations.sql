/*
  Staging model for the nation_codes seed.
  Grain: one row per nation.
*/

with source as (

    select *
    from {{ ref('nation_codes') }}

),

renamed as (

    select
        nation_id,
        nation_name,
        region_key,
        region_name,
        comment as nation_comment

    from source

)

select *
from renamed
