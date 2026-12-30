with source as (
    select * from {{ source('raw', 'cards') }}
),

renamed as (
    select
        --ids
        id as card_id,
        client_id as user_id,

        --card details
        card_brand,
        card_type,
        to_date(expires, 'MM/yyyy') as expires_date,
        case 
            when has_chip = 'YES' then true
            when has_chip = 'NO' then false
        end as has_chip,
        num_cards_issued,
        cast(replace(credit_limit, '$', '') as decimal(12, 2)) as credit_limit,
        to_date(acct_open_date, 'MM/yyyy') as acct_open_date,
        year_pin_last_changed
    from source
)

select * from renamed