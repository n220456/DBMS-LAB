select * from taxpayer;
select * from income_record;
select * from financial_year;
select * from income_category;

select full_name from taxpayer
where taxpayer_id in (select taxpayer_id from income_record where category_id=1
union 
select taxpayer_id from income_record where category_id=2);

select income_source from income_record
where year_id in (select year_id from financial_year where year_label="2024-2025" 
union 
select year_id from financial_year where year_label="2025-2026");


select * from taxpayer where occupation="Teacher"
union 
select * from taxpayer where occupation="Software Engineer";

-- part E

select full_name from taxpayer
where taxpayer_id in (select taxpayer_id from income_record where category_id=1
intersect
select taxpayer_id from income_record where category_id=2);

select income_source from income_record
where year_id in (select year_id from financial_year where year_label="2024-2025" 
intersect
select year_id from financial_year where year_label="2025-2026");

-- part F

select full_name from taxpayer
where taxpayer_id in (select taxpayer_id from income_record where category_id=1
except
select taxpayer_id from income_record where category_id=2);

select income_source from income_record
where year_id in (select year_id from financial_year where year_label="2024-2025" 
except
select year_id from financial_year where year_label="2025-2026");









