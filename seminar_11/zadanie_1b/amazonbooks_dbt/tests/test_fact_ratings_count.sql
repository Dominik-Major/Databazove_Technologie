WITH staging AS (

    SELECT COUNT(*) AS row_count
    FROM {{ ref('stg_ratings') }}

),

fact AS (

    SELECT COUNT(*) AS row_count
    FROM {{ ref('fact_ratings') }}

)

SELECT
    staging.row_count AS staging_count,
    fact.row_count AS fact_count

FROM staging

CROSS JOIN fact

WHERE staging.row_count <> fact.row_count