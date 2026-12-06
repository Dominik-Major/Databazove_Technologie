WITH books AS (

    SELECT
        isbn,
        title,
        release_year,
        author,
        publisher,

        ROW_NUMBER() OVER (
            PARTITION BY isbn
            ORDER BY
                (title IS NOT NULL) DESC,
                (author IS NOT NULL) DESC,
                (publisher IS NOT NULL) DESC,
                (release_year IS NOT NULL) DESC,
                title,
                author,
                publisher,
                release_year
        ) AS rn

    FROM {{ ref('stg_books') }}

    WHERE isbn IS NOT NULL

),

deduplicated AS (

    SELECT
        isbn,
        title,
        release_year,
        author,
        publisher

    FROM books

    WHERE rn = 1

)

SELECT
    MD5(b.isbn) AS book_id,

    b.isbn,
    b.title,
    b.release_year,

    a.author_id,
    p.publisher_id

FROM deduplicated b

LEFT JOIN {{ ref('dim_author') }} a
    ON b.author = a.author_name

LEFT JOIN {{ ref('dim_publisher') }} p
    ON b.publisher = p.publisher_name