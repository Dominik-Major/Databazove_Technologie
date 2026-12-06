WITH source_data AS (

    SELECT *
    FROM {{ source('bronze', 'occupations') }}

),

cleaned AS (

    SELECT
        CAST(NULLIF(TRIM(occupationid), '') AS INTEGER)
            AS occupation_id,

        NULLIF(TRIM(name), '') AS occupation_name,

        _source_file,
        _loaded_at

    FROM source_data

)

SELECT *
FROM cleaned