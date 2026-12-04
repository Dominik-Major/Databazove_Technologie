WITH cities AS (
    SELECT city, country
    FROM {{ ref('stg_customers') }}

    UNION

    SELECT city, country
    FROM {{ ref('stg_suppliers') }}
)

SELECT
    CAST(ROW_NUMBER() OVER (
        ORDER BY c.country_id, ci.city
    ) AS INTEGER) AS city_id,
    ci.city AS city_name,
    c.country_id
FROM cities ci
JOIN {{ ref('dim_country') }} c
    ON ci.country = c.country_name
WHERE ci.city IS NOT NULL