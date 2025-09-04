select
  cast(account_id as number)      as account_id,
  trim(account_code)              as account_code,
  trim(account_name)              as account_name,
  trim(parent_account_code)       as parent_account_code,
  coalesce(is_active, true)       as is_active,
  cast(coalesce(load_ts,current_timestamp()) as timestamp_ntz) as load_ts
from {{ source('raw','accounts') }}
