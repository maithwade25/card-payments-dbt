with users as (
    select * from {{ ref('stg_users') }}
), 

final as (
    select
        user_id, 
        -- demographics
        current_age, 
        case
            when current_age < 30 then '18-29'
            when current_age < 45 then '30-44'
            when current_age < 60 then '45-59'
            else '60+'
        end as age_band, 
        birth_year, 
        gender,
        -- financials
        yearly_income, 
        per_capita_income, 
        total_debt,
        credit_score,
        case
            when credit_score < 580 then 'Poor'
            when credit_score < 670 then 'Fair'
            when credit_score < 740 then 'Good'
            when credit_score < 800 then 'Very Good'
            else 'Exceptional'
        end as credit_score_band,
        num_credit_cards
    
    from users
)

select * from final