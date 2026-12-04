SELECT
    c.category_id,
    c.category_name,
    COUNT(DISTINCT f.order_id) AS total_orders,
    SUM(f.quantity) AS total_quantity,
    ROUND(SUM(f.total_amount), 2) AS total_sales
FROM {{ ref('fact_orderdetails') }} f
JOIN {{ ref('dim_product') }} p
    ON f.product_id = p.product_id
JOIN {{ ref('dim_category') }} c
    ON p.category_id = c.category_id
GROUP BY
    c.category_id,
    c.category_name