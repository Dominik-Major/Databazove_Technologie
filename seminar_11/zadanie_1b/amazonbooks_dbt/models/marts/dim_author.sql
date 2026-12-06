WITH authors AS (

    SELECT DISTINCT
        author AS author_name

    FROM {{ ref('stg_books') }}

    WHERE author IS NOT NULL

)

SELECT
    MD5(author_name) AS author_id,
    author_name

FROM authors