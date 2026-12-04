SELECT
    rating_id,
    user_id,
    movie_id,
    TO_CHAR(rated_at, 'YYYYMMDD')::INT AS date_id,
    TO_CHAR(rated_at, 'HH24MISS')::INT AS time_id,
    rating,
    1 AS rating_count,
    ROUND(rating * 100 / 5)::INT AS rating_percentage
FROM {{ ref('stg_ratings') }}