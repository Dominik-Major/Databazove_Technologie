SELECT
    p.product_id,
    p.product_name,
    c.category_id,
    s.supplier_id,
    p.unit,
    p.price
FROM {{ ref('stg_products') }} p
LEFT JOIN {{ ref('dim_category') }} c
    ON p.category_id = c.category_id
LEFT JOIN {{ ref('dim_supplier') }} s
    ON p.supplier_id = s.supplier_id