-- Day 3: Most wanted
-- Write SQLite SQL (Turso). The result of your last statement is your answer.
SELECT 
  toys.name as toy
  ,count(toy_id) as wishes
FROM 
  wishes
left join 
  toys
on 
  wishes.toy_id = toys.id
group by 
  toy_id
order by 
  wishes desc, toys.name asc
LIMIT 3
;