WITH source_data AS (

    SELECT *
    FROM {{ source('bronze', 'books') }}

),

cleaned AS (

    SELECT
        NULLIF(UPPER(TRIM(isbn)), '') AS isbn,
        NULLIF(TRIM(title), '') AS title,
        NULLIF(TRIM(author), '') AS author,

        CASE
            WHEN TRIM(year) ~ '^[0-9]{4}$'
            THEN CAST(TRIM(year) AS INTEGER)
            ELSE NULL
        END AS release_year,

        NULLIF(TRIM(publisher), '') AS publisher,

        _source_file,
        _loaded_at

    FROM source_data

)

SELECT *
FROM cleaned