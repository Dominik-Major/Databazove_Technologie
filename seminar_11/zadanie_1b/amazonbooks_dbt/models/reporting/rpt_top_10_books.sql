SELECT
    b.book_id,
    b.isbn,
    b.title,
    a.author_name,
    p.publisher_name,
    b.release_year,

    COUNT(f.rating_id) AS rating_count,

    ROUND(
        AVG(f.rating)::NUMERIC, 2
    ) AS avg_rating

FROM {{ ref('fact_ratings') }} f

JOIN {{ ref('dim_book') }} b
    ON f.book_id = b.book_id

LEFT JOIN {{ ref('dim_author') }} a
    ON b.author_id = a.author_id

LEFT JOIN {{ ref('dim_publisher') }} p
    ON b.publisher_id = p.publisher_id

GROUP BY
    b.book_id,
    b.isbn,
    b.title,
    a.author_name,
    p.publisher_name,
    b.release_year

ORDER BY
    rating_count DESC,
    avg_rating DESC,
    b.isbn

LIMIT 10