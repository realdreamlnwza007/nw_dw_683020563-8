-- มิติลูกค้า: 1 แถว = ลูกค้า 1 ราย
select
    row_number() over (order by customer_id) as customer_key,
    customer_id,
    company,
    last_name,
    first_name,
    email_address,
    job_title,
    business_phone,
    home_phone,
    mobile_phone,
    fax_number,
    address,
    city,
    state_province,
    zip_postal_code,
    country_region,
    web_page,
    notes,
    current_timestamp as insertion_timestamp
from {{ ref('stg_customers') }}