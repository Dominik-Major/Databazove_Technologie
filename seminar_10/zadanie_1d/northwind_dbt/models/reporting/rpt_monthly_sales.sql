SELECT
    y.year_number,
    m.month_number,
    m.month_name,
    m.month_id,
    COUNT(DISTINCT f.order_id) AS total_orders,
    SUM(f.quantity) AS total_quantity,
    ROUND(SUM(f.total_amount), 2) AS total_sales
FROM {{ ref('fact_orderdetails') }} f
JOIN {{ ref('dim_date') }} d
    ON f.date_id = d.date_id
JOIN {{ ref('dim_month') }} m
    ON d.month_id = m.month_id
JOIN {{ ref('dim_year') }} y
    ON m.year_id = y.year_id
GROUP BY
    y.year_number,
    m.month_number,
    m.month_name,
    m.month_id