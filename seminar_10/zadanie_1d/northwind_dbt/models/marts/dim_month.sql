SELECT DISTINCT
    CAST(TO_CHAR(o.order_date, 'YYYYMM') AS INTEGER) AS month_id,
    CAST(EXTRACT(MONTH FROM o.order_date) AS INTEGER) AS month_number,
    TO_CHAR(o.order_date, 'FMMonth') AS month_name,
    y.year_id
FROM {{ ref('stg_orders') }} o
JOIN {{ ref('dim_year') }} y
    ON EXTRACT(YEAR FROM o.order_date) = y.year_number