SELECT
    c.customer_id,
    c.customer_name,
    c.contact_name,
    a.address_id
FROM {{ ref('stg_customers') }} c
LEFT JOIN {{ ref('dim_country') }} co
    ON c.country = co.country_name
LEFT JOIN {{ ref('dim_city') }} ci
    ON c.city = ci.city_name
    AND co.country_id = ci.country_id
LEFT JOIN {{ ref('dim_address') }} a
    ON c.address = a.street_address
    AND c.postal_code IS NOT DISTINCT FROM a.postal_code
    AND ci.city_id = a.city_id