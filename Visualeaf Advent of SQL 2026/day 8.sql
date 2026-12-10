SELECT 
  e.name as elf
  ,count(*) as entries
FROM 
  nice_list_log nll
left join 
  elves e
on 
  nll.recorded_by = e.id
where
  time(logged_at) >= '00:00:00'
  and time(logged_at) < '05:00:00'
group BY
  e.name
order by 
  entries desc
  , elf asc
;