{{ config(materialized='view') }}

with date_spine as (
  {{ dbt_utils.date_spine(
      datepart='week',
      start_date="cast('2023-01-02' as date)",
      end_date="dateadd(day, 7, date_trunc('week', current_date))"
  ) }}
)
select date_week as snapshot_week
from date_spine
order by snapshot_week
