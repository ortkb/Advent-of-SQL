-- Day 1: Report for duty
-- Write SQLite SQL (Turso). The result of your last statement is your answer.
SELECT 
  name
FROM elves
where 
  department = 'Wrapping'
order by 
  name asc
;