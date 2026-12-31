with source as (
    select * from {{ source('raw', 'mcc_codes') }}
),

renamed as (
    select
        cast(mcc as int) as mcc, 
        description as merchant_category
    from source
)

select * from renamed