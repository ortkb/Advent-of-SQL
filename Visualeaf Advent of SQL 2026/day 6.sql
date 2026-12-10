-- Day 6: Changed overnight
-- Write SQLite SQL (Turso). The result of your last statement is your answer.

with previous_date as (
  SELECT 
    child_id
    , sum(points) as total_points
  FROM 
    nice_list_log
  where 
    date(logged_at) < '2026-11-17'
  group by 
    child_id
)

,current_date as (
  SELECT 
    child_id
    , sum(points) as total_points
  FROM 
    nice_list_log
  group by 
    child_id
)

select 
  count(cd.child_id) as children
from 
  current_date cd
left join 
  previous_date pd
on cd.child_id = pd.child_id
WHERE
  coalesce(pd.total_points, 0) >= 0
  and cd.total_points < 0
;