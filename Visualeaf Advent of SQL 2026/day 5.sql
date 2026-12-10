-- Day 5: Checking it twice
-- Write SQLite SQL (Turso). The result of your last statement is your answer.
with status_cte as (
  SELECT 
    child_id
    , case 
        when sum(points) >= 0 
          then 'nice'
        else 'naughty'
      end as status
  FROM 
    nice_list_log
  group by 
    child_id
)

select 
  status
  , count(child_id) as children
from 
  status_cte
group by status
;
