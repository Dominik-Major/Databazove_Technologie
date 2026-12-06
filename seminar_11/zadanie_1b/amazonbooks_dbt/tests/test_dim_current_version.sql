SELECT
    user_id

FROM {{ ref('dim_user') }}

GROUP BY user_id

HAVING COUNT(*) FILTER (
    WHERE is_current = TRUE
) <> 1