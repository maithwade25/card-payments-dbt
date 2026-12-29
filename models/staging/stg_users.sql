with source as (
    select * from {{ source('raw', 'users') }}
), 

renamed as (
    select
        --ids 
        id as user_id, 

        -- demographics
        current_age, 
        retirement_age, 
        birth_year, 
        birth_month,
        gender,

        --financials: remove "$" and convert to numbers
        cast(replace(yearly_income, '$', '') as decimal(12, 2)) as yearly_income,
        cast(replace(per_capita_income, '$', '') as decimal(12, 2)) as per_capita_income,
        cast(replace(total_debt, '$', '') as decimal(12, 2)) as total_debt,
        credit_score,
        num_credit_cards
    from source

)

select * from renamed