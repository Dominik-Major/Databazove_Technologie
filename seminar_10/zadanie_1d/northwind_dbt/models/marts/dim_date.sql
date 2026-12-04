SELECT DISTINCT
    CAST(TO_CHAR(o.order_date, 'YYYYMMDD') AS INTEGER) AS date_id,
    o.order_date AS full_date,
    CAST(EXTRACT(DAY FROM o.order_date) AS INTEGER) AS day_number,
    m.month_id
FROM {{ ref('stg_orders') }} o
JOIN {{ ref('dim_month') }} m
    ON CAST(TO_CHAR(o.order_date, 'YYYYMM') AS INTEGER) = m.month_id