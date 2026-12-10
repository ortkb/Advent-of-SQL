-- Day 7: The night shift
-- Write SQLite SQL (Turso). The result of your last statement is your answer.
SELECT 
  date(logged_at) as night
  ,count(*) as entries
FROM nice_list_log
where
  time(logged_at) >= '00:00:00'
  and time(logged_at) < '05:00:00'
group BY
  date(logged_at)
;