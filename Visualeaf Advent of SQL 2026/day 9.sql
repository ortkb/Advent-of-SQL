-- Day 9: Wish you were here
-- Write SQLite SQL (Turso). The result of your last statement is your answer.

SELECT 
  e.name as elf
  , count(*) as entries
FROM 
  nice_list_log nll
left join 
  elf_leave el
on 
  nll.recorded_by = el.elf_id
left join 
  elves e
ON
  nll.recorded_by = e.id
where
  date(logged_at) between from_date and to_date
group by 
  elf
;