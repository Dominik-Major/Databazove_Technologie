WITH source_data AS (

    SELECT *
    FROM {{ source('bronze', 'users') }}

),

cleaned AS (

    SELECT
        CAST(NULLIF(TRIM(userid), '') AS INTEGER)
            AS user_id,

        NULLIF(TRIM(fname), '') AS first_name,
        NULLIF(TRIM(lname), '') AS last_name,

        CASE
            WHEN TRIM(age) ~ '^[0-9]{1,3}$'
            THEN
                CASE
                    WHEN CAST(TRIM(age) AS INTEGER)
                        BETWEEN 1 AND 120
                    THEN CAST(TRIM(age) AS INTEGER)
                    ELSE NULL
                END
            ELSE NULL
        END AS age,

        NULLIF(LOWER(TRIM(gender)), '') AS gender,

        CAST(NULLIF(TRIM(occupationid), '') AS INTEGER)
            AS occupation_id,

        CAST(NULLIF(TRIM(educationid), '') AS INTEGER)
            AS education_id,

        _source_file,
        _loaded_at

    FROM source_data

)

SELECT *
FROM cleaned