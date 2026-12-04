SELECT DISTINCT
    CAST(EXTRACT(YEAR FROM order_date) AS INTEGER) AS year_id,
    CAST(EXTRACT(YEAR FROM order_date) AS INTEGER) AS year_number
FROM {{ ref('stg_orders') }}
WHERE order_date IS NOT NULL