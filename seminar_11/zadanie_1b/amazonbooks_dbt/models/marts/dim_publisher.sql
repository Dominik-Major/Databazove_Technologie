WITH publishers AS (

    SELECT DISTINCT
        publisher AS publisher_name

    FROM {{ ref('stg_books') }}

    WHERE publisher IS NOT NULL

)

SELECT
    MD5(publisher_name) AS publisher_id,
    publisher_name

FROM publishers