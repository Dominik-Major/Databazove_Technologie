SELECT
    TO_CHAR(t, 'HH24MISS')::INT AS time_id,
    t AS full_time,
    EXTRACT(HOUR FROM t)::INT AS hour,
    EXTRACT(MINUTE FROM t)::INT AS minute,
    EXTRACT(SECOND FROM t)::INT AS second,
    CASE
        WHEN t < TIME '06:00' THEN 'Night'
        WHEN t < TIME '12:00' THEN 'Morning'
        WHEN t < TIME '18:00' THEN 'Afternoon'
        ELSE 'Evening'
    END AS time_of_day
FROM (
    SELECT DISTINCT
        DATE_TRUNC('second', rated_at)::TIME AS t
    FROM {{ ref('stg_ratings') }}
) times