SELECT TRIM(id)::INT AS group_id, TRIM(name) AS name
    FROM {{source('bronze','age_group')}}