WITH months AS (

    SELECT
        y.year_id,
        y.year_number,
        m.month_number

    FROM {{ ref('dim_year') }} y

    CROSS JOIN GENERATE_SERIES(1, 12) AS m(month_number)

)

SELECT
    year_number * 100 + month_number AS month_id,

    month_number,

    TO_CHAR(
        MAKE_DATE(year_number, month_number, 1),
        'FMMonth'
    ) AS month_name,

    year_id

FROM months