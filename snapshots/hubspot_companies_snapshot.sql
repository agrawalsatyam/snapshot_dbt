{% snapshot hubspot_companies_snapshot %}

{{
    config(
      target_schema='snapshots',
      unique_key='id',
      strategy='timestamp',
      updated_at='updatedat'
    )
}}

SELECT
    *,   -- include all ~620 columns
    DATE_TRUNC('week', updatedat)::date AS snapshot_week
FROM {{ source('hubspot', 'hubspot_direct_companies') }}

{% endsnapshot %}

