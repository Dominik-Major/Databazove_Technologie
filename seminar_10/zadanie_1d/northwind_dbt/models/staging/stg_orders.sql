SELECT
    CAST(NULLIF(TRIM(orderid), '') AS INTEGER) AS order_id,
    CAST(NULLIF(TRIM(customerid), '') AS INTEGER) AS customer_id,
    CAST(NULLIF(TRIM(employeeid), '') AS INTEGER) AS employee_id,
    CAST(NULLIF(TRIM(orderdate), '') AS DATE) AS order_date,
    CAST(NULLIF(TRIM(shipperid), '') AS INTEGER) AS shipper_id
FROM {{ source('bronze', 'orders') }}