 USE taxationdb;
select * from taxpayer;
select * from income_record;
select * from financial_year;
select * from income_category;

select * from taxpayer t
inner join income_record i
on t.taxpayer_id=i.taxpayer_id
inner join income_category c
on i.category_id =c.category_id
where c.category_name="Salary";

select t.full_name,c.category_name,t.occupation,i.income_source from taxpayer t
inner join income_record i
on t.taxpayer_id=i.taxpayer_id
inner join income_category c
on i.category_id =c.category_id
where c.category_name="Business";

select t.*,f.start_date,f.end_date from taxpayer t
inner join income_record i
on t.taxpayer_id=i.taxpayer_id
inner join income_category c
on i.category_id =c.category_id
inner join financial_year f
on i.year_id=f.year_id;

select t.*,c.description from taxpayer t
inner join income_record i
on t.taxpayer_id=i.taxpayer_id
inner join income_category c
on i.category_id =c.category_id;

select t.full_name,t.pan_number,t.occupation,i.income_source,i.amount,f.year_label,f.start_date,f.end_date from taxpayer t
inner join income_record i
on t.taxpayer_id=i.taxpayer_id
inner join income_category c
on i.category_id =c.category_id
inner join financial_year f
on i.year_id=f.year_id;


