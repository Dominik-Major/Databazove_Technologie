SELECT
    CAST(NULLIF(TRIM(orderdetailid), '') AS INTEGER) AS order_detail_id,
    CAST(NULLIF(TRIM(orderid), '') AS INTEGER) AS order_id,
    CAST(NULLIF(TRIM(productid), '') AS INTEGER) AS product_id,
    CAST(NULLIF(TRIM(quantity), '') AS INTEGER) AS quantity
FROM {{ source('bronze', 'orderdetails') }}