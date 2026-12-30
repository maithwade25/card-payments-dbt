with source as (
    select * from {{ source('raw', 'transactions') }}
),

renamed as (
    select
        -- ids
        id as transaction_id, 
        client_id as user_id,
        card_id,

        -- transaction details
        date as transaction_at, 
        cast(replace(amount, '$', '') as decimal(12, 2)) as amount,
        use_chip as payment_method,
        errors,

        -- merchant details
        merchant_id,
        merchant_city,
        merchant_state,
        mcc
        
    from source
)

select * from renamed