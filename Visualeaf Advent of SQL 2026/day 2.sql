-- Day 2: Letters from everywhere
-- Write SQLite SQL (Turso). The result of your last statement is your answer.
SELECT 
  country
  ,count(*)  as children
FROM 
  children
group by 
  country
order by 
  count(*) desc
  , country asc
;