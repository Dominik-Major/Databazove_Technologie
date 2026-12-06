WITH users AS (

    SELECT *
    FROM {{ ref('snap_users') }}

)

SELECT
    u.dbt_scd_id AS user_key,

    u.user_id,
    u.first_name,
    u.last_name,
    u.age,
    u.gender,

    o.occupation_id,
    e.education_id,

    u.dbt_valid_from AS valid_from,
    u.dbt_valid_to AS valid_to,

    CASE
        WHEN u.dbt_valid_to IS NULL THEN TRUE
        ELSE FALSE
    END AS is_current

FROM users u

LEFT JOIN {{ ref('dim_occupation') }} o
    ON u.occupation_id = o.occupation_id

LEFT JOIN {{ ref('dim_education') }} e
    ON u.education_id = e.education_id