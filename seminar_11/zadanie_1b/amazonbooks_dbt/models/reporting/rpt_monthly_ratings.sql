SELECT
    m.month_id,
    y.year_number,
    m.month_number,
    m.month_name,

    MAKE_DATE(
        y.year_number,
        m.month_number,
        1
    ) AS month_start,

    COUNT(f.rating_id) AS rating_count,

    ROUND(
        AVG(f.rating)::NUMERIC, 2
    ) AS avg_rating

FROM {{ ref('dim_year') }} y

JOIN {{ ref('dim_month') }} m
    ON y.year_id = m.year_id

JOIN {{ ref('dim_date') }} d
    ON m.month_id = d.month_id

LEFT JOIN {{ ref('fact_ratings') }} f
    ON d.date_id = f.date_id

GROUP BY
    m.month_id,
    y.year_number,
    m.month_number,
    m.month_name