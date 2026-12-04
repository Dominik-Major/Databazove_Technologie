SELECT
    co.country_id,
    co.country_name,
    COUNT(DISTINCT f.customer_id) AS total_customers,
    COUNT(DISTINCT f.order_id) AS total_orders,
    SUM(f.quantity) AS total_quantity,
    ROUND(SUM(f.total_amount), 2) AS total_sales
FROM {{ ref('fact_orderdetails') }} f
JOIN {{ ref('dim_customer') }} c
    ON f.customer_id = c.customer_id
JOIN {{ ref('dim_address') }} a
    ON c.address_id = a.address_id
JOIN {{ ref('dim_city') }} ci
    ON a.city_id = ci.city_id
JOIN {{ ref('dim_country') }} co
    ON ci.country_id = co.country_id
GROUP BY
    co.country_id,
    co.country_name