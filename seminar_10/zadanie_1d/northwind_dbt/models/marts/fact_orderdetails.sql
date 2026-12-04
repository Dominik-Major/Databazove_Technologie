SELECT
    od.order_detail_id,
    o.order_id,
    p.product_id,
    c.customer_id,
    e.employee_id,
    s.shipper_id,
    d.date_id,
    od.quantity,
    p.price AS unit_price,
    CAST(0 AS NUMERIC(5,4)) AS discount,
    CAST(od.quantity * p.price AS NUMERIC(14,2)) AS total_amount

FROM {{ ref('stg_orderdetails') }} od

JOIN {{ ref('stg_orders') }} o
    ON od.order_id = o.order_id

JOIN {{ ref('dim_product') }} p
    ON od.product_id = p.product_id

JOIN {{ ref('dim_customer') }} c
    ON o.customer_id = c.customer_id

JOIN {{ ref('dim_employee') }} e
    ON o.employee_id = e.employee_id

JOIN {{ ref('dim_shipper') }} s
    ON o.shipper_id = s.shipper_id

JOIN {{ ref('dim_date') }} d
    ON o.order_date = d.full_date