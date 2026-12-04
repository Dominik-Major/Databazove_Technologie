SELECT
    s.supplier_id,
    s.supplier_name,
    s.contact_name,
    a.address_id
FROM {{ ref('stg_suppliers') }} s
LEFT JOIN {{ ref('dim_country') }} co
    ON s.country = co.country_name
LEFT JOIN {{ ref('dim_city') }} ci
    ON s.city = ci.city_name
    AND co.country_id = ci.country_id
LEFT JOIN {{ ref('dim_address') }} a
    ON s.address = a.street_address
    AND s.postal_code IS NOT DISTINCT FROM a.postal_code
    AND ci.city_id = a.city_id