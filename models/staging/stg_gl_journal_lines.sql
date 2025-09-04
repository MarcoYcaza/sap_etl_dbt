{{ config(materialized='view') }}

with src as (
  select
    line_id,
    journal_id,
    account_id,
    posted_at,
    amount,
    currency,
    load_ts
  from {{ source('raw','gl_journal_lines') }}
)
select
  line_id::number            as line_id,
  journal_id::number         as journal_id,
  account_id::number         as account_id,
  posted_at::timestamp_ntz   as posted_at,     -- your CSV load made this parsable
  amount::number(18,2)       as amount,
  upper(currency)            as currency,
  load_ts::timestamp_ntz     as load_ts
from src
