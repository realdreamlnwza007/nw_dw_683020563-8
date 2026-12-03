-- มิติบริษัทขนส่ง: 1 แถว = บริษัทขนส่ง 1 ราย + แถว Unknown 1 แถว
select
    row_number() over (order by shipper_id) as shipper_key,  -- surrogate key
    shipper_id,
    company as shipper_company,
    address,
    city,
    state_province,
    zip_postal_code,
    country_region,
    current_timestamp as insertion_timestamp
from {{ ref('stg_shippers') }}

union all

select
    0 as shipper_key,
    null as shipper_id,
    'Unknown' as shipper_company,
    null as address,
    null as city,
    null as state_province,
    null as zip_postal_code,
    null as country_region,
    current_timestamp as insertion_timestamp