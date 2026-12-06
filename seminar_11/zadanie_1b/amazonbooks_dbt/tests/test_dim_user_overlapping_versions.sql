WITH versions AS (

    SELECT
        user_key,
        user_id,
        valid_from,
        valid_to,

        LEAD(valid_from) OVER (
            PARTITION BY user_id
            ORDER BY valid_from, user_key
        ) AS next_valid_from

    FROM {{ ref('dim_user') }}

)

SELECT *

FROM versions

WHERE next_valid_from IS NOT NULL

    AND (
        valid_to IS NULL
        OR valid_to > next_valid_from
    )