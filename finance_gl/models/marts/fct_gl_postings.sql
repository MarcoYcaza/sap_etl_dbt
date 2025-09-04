{{ config(materialized='view') }}
/*{{ 
    config(
        materialized='incremental',
        unique_key='line_id',
        on_schema_change='sync'
    )
}}*/

select
    jl.line_id,
    jl.journal_id,
    jl.account_id,
    a.account_code,
    a.account_name,
    jl.posted_at,
    jl.amount,
    jl.currency,
    jl.load_ts                -- <-- add this
from {{ ref('stg_gl_journal_lines') }} jl
left join {{ ref('stg_accounts') }} a 
  on jl.account_id = a.account_id

/*{% if is_incremental() %}
where jl.load_ts > (
    select coalesce(max(t.load_ts), to_timestamp_ntz('1900-01-01'))
    from {{ this }} as t
)
{% endif %}*/
