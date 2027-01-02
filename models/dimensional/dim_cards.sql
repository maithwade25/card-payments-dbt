with cards as (
    select * from {{ ref('stg_cards') }}
),

final as (
    select
        card_id,
        user_id,
        card_brand,
        card_type,
        credit_limit,
        has_chip
        
    from cards
)

select * from final

