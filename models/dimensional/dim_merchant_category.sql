with mcc_codes as (
    select * from {{ ref('stg_mcc_codes') }}

), 

final as (
    select
        mcc, 
        merchant_category
    
    from mcc_codes
)

select * from final