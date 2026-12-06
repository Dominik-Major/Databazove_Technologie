WITH source_data AS (

    SELECT *
    FROM {{ source('bronze', 'education_levels') }}

),

cleaned AS (

    SELECT
        CAST(NULLIF(TRIM(educationid), '') AS INTEGER)
            AS education_id,

        NULLIF(TRIM(name), '') AS education_name,

        _source_file,
        _loaded_at

    FROM source_data

)

SELECT *
FROM cleaned