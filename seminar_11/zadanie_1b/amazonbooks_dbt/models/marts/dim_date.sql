WITH dates AS (

    SELECT
        m.month_id,

        GENERATE_SERIES(
            MAKE_DATE(y.year_number, m.month_number, 1),
            MAKE_DATE(y.year_number, m.month_number, 1)
                + INTERVAL '1 month'
                - INTERVAL '1 day',
            INTERVAL '1 day'
        )::DATE AS full_date

    FROM {{ ref('dim_month') }} m

    JOIN {{ ref('dim_year') }} y
        ON m.year_id = y.year_id

)

SELECT
    TO_CHAR(full_date, 'YYYYMMDD')::INTEGER AS date_id,

    full_date,

    EXTRACT(DAY FROM full_date)::INTEGER AS day_number,

    month_id

FROM dates