WITH ratings AS (

    SELECT *
    FROM {{ ref('stg_ratings') }}

),

users AS (

    SELECT
        *,

        ROW_NUMBER() OVER (
            PARTITION BY user_id
            ORDER BY valid_from, user_key
        ) AS version_number

    FROM {{ ref('dim_user') }}

)

SELECT
    r.rating_id,

    b.book_id,
    u.user_key,
    d.date_id,

    r.rating,
    r.rating_timestamp

FROM ratings r

LEFT JOIN {{ ref('dim_book') }} b
    ON r.isbn = b.isbn

LEFT JOIN users u
    ON r.user_id = u.user_id

    AND (
        (
            r.rating_timestamp >= u.valid_from
            AND (
                r.rating_timestamp < u.valid_to
                OR u.valid_to IS NULL
            )
        )
        OR (
            u.version_number = 1
            AND r.rating_timestamp < u.valid_from
        )
    )

LEFT JOIN {{ ref('dim_date') }} d
    ON r.rating_date = d.full_date