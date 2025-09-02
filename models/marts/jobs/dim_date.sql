
-- models/marts/jobs/dim_date.sql
{{ config(materialized='table') }}

with dates as (
    -- Generate dates from 2025-01-01 to 2025-12-31 to cover our data
    select dateadd(day, seq4(), '2025-01-01') as date_day
    from table(generator(rowcount => 366))  -- 366 days to cover leap year
    where date_day <= '2025-12-31'
)
select
  date_day,
  year(date_day) as year,
  month(date_day) as month,
  day(date_day) as day,
  to_char(date_day, 'YYYY-MM') as year_month,
  dayofweekiso(date_day) as iso_dow,
  weekiso(date_day) as iso_week
from dates
order by date_day
