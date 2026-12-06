WITH date_bounds AS (

    SELECT
        EXTRACT(YEAR FROM MIN(rating_date))::INTEGER
            AS min_year,

        EXTRACT(YEAR FROM MAX(rating_date))::INTEGER
            AS max_year

    FROM {{ ref('stg_ratings') }}

),

years AS (

    SELECT
        GENERATE_SERIES(min_year, max_year) AS year_number

    FROM date_bounds

)

SELECT
    year_number AS year_id,
    year_number

FROM years