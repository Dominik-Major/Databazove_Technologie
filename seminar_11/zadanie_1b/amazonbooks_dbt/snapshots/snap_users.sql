{% snapshot snap_users %}

{{
    config(
        target_schema='dbt_snapshots',
        unique_key='user_id',
        strategy='check',
        check_cols=[
            'first_name',
            'last_name',
            'age',
            'gender',
            'occupation_id',
            'education_id'
        ]
    )
}}

SELECT
    user_id,
    first_name,
    last_name,
    age,
    gender,
    occupation_id,
    education_id
FROM {{ ref('stg_users') }}

{% endsnapshot %}