-- Day 10: Reindeer games
-- Write SQLite SQL (Turso). The result of your last statement is your answer.
SELECT 
  name as reindeer
  , sum(km) as km
FROM 
  flights f
left join
  reindeer r
on 
  f.reindeer_id = r.id
where 
  strftime('%m', flown_on) = '11' -- Get the month from date
group by 
  name
order by 
  km desc
  , name asc
;