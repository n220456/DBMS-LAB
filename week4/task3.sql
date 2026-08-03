 USE taxationdb;
select * from taxpayer;
select * from income_record;
select * from financial_year;
select * from income_category;

select * from taxpayer t
left outer join income_record i
on t.taxpayer_id=i.taxpayer_id;

select * from income_record i
right outer join income_category c
on i.category_id=c.category_id;

select * from taxpayer t
right outer join income_record i
on t.taxpayer_id=i.taxpayer_id
union 
select * from taxpayer t
left outer join income_record i
on t.taxpayer_id=i.taxpayer_id;

select * from taxpayer 
cross join financial_year;

select * from taxpayer t1
inner join taxpayer t2
on t1.taxpayer_id!=t2.taxpayer_id and t1.occupation =t2.occupation;
