SELECT *

FROM {{ ref('dim_user') }}

WHERE
    valid_to <= valid_from

    OR (
        is_current = TRUE
        AND valid_to IS NOT NULL
    )

    OR (
        is_current = FALSE
        AND valid_to IS NULL
    )