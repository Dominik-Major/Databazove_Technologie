SELECT
    e.education_id,
    e.education_name,

    COUNT(f.rating_id) AS rating_count,

    COUNT(DISTINCT u.user_id) AS user_count,

    ROUND(
        AVG(f.rating)::NUMERIC, 2
    ) AS avg_rating

FROM {{ ref('fact_ratings') }} f

JOIN {{ ref('dim_user') }} u
    ON f.user_key = u.user_key

JOIN {{ ref('dim_education') }} e
    ON u.education_id = e.education_id

GROUP BY
    e.education_id,
    e.education_name