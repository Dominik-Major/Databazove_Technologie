WITH countries AS (
    SELECT country
    FROM {{ ref('stg_customers') }}

    UNION

    SELECT country
    FROM {{ ref('stg_suppliers') }}
)

SELECT
    CAST(ROW_NUMBER() OVER (ORDER BY country) AS INTEGER) AS country_id,
    country AS country_name
FROM countries
WHERE country IS NOT NULL