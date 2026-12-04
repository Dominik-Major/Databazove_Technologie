SELECT
    CAST(NULLIF(TRIM(productid), '') AS INTEGER) AS product_id,
    NULLIF(TRIM(productname), '') AS product_name,
    CAST(NULLIF(TRIM(supplierid), '') AS INTEGER) AS supplier_id,
    CAST(NULLIF(TRIM(categoryid), '') AS INTEGER) AS category_id,
    NULLIF(TRIM(unit), '') AS unit,
    CAST(NULLIF(TRIM(price), '') AS NUMERIC(10,2)) AS price
FROM {{ source('bronze', 'products') }}