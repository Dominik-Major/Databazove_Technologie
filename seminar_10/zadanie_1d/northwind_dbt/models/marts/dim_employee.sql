SELECT
    employee_id,
    first_name,
    last_name,
    birth_date
FROM {{ ref('stg_employees') }}