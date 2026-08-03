 -- LAB 4
 USE taxationdb;
select * from taxpayer;
select * from income_record;
select * from financial_year;
select * from income_category;

SHOW tables;

select * from taxpayer t
inner join income_record i
on t.taxpayer_id=i.taxpayer_id;

select * from taxpayer t
inner join income_record i
on t.taxpayer_id=i.taxpayer_id
inner join income_category c
on i.category_id =c.category_id;

select * from income_record i
inner join financial_year f
on i.year_id=f.year_id;

select t.full_name,t.annual_income,i.amount from taxpayer t
inner join income_record i
on t.taxpayer_id=i.taxpayer_id;

select t.full_name,i.income_source,c.category_name,f.year_label from taxpayer t
inner join income_record i
on t.taxpayer_id=i.taxpayer_id
inner join income_category c
on i.category_id =c.category_id
inner join financial_year f
on i.year_id=f.year_id;





