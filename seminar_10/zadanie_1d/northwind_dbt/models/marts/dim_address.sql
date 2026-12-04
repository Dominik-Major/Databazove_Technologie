WITH addresses AS (
    SELECT address, postal_code, city, country
    FROM {{ ref('stg_customers') }}

    UNION

    SELECT address, postal_code, city, country
    FROM {{ ref('stg_suppliers') }}
)

SELECT
    CAST(ROW_NUMBER() OVER (
        ORDER BY ci.city_id, a.address, a.postal_code
    ) AS INTEGER) AS address_id,
    a.address AS street_address,
    a.postal_code,
    ci.city_id
FROM addresses a
JOIN {{ ref('dim_country') }} co
    ON a.country = co.country_name
JOIN {{ ref('dim_city') }} ci
    ON a.city = ci.city_name
    AND co.country_id = ci.country_id
WHERE a.address IS NOT NULL