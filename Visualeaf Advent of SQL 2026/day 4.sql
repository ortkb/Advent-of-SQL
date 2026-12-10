-- Day 4: Workshop hours
-- Write SQLite SQL (Turso). The result of your last statement is your answer.
SELECT 
  category
  ,sum(build_minutes) / 60.0 as hours
FROM toys t
inner JOIN
  wishes w 
ON
  t.id = w.toy_id
group by 
  category
order by hours desc
  , category asc
;