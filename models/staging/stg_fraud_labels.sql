with source as (
    select * from {{ source('raw', 'fraud_labels') }}
),

renamed as (
    select 
        transaction_id,
        case 
            when is_fraud = 'Yes' then true
            when is_fraud = 'No' then false
        end as is_fraud
    
    from source
)

select * from renamed