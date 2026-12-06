WITH source_data AS (

    SELECT *
    FROM {{ source('bronze', 'ratings') }}

),

cleaned AS (

    SELECT
        ratingid AS rating_id,

        NULLIF(UPPER(TRIM(isbn)), '') AS isbn,

        CAST(NULLIF(TRIM(userid), '') AS INTEGER)
            AS user_id,

        CAST(NULLIF(TRIM(rating), '') AS DOUBLE PRECISION)
            AS rating,

        CAST(NULLIF(TRIM(datetime), '') AS TIMESTAMP)
            AS rating_timestamp,

        CAST(NULLIF(TRIM(datetime), '') AS DATE)
            AS rating_date,

        _source_file,
        _loaded_at

    FROM source_data

)

SELECT *
FROM cleaned