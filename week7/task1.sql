use taxationdb;
select * from taxpayer;
select * from income_record;
select * from income_category;
select * from financial_year;

create view max_income as
select * from income_record
order by amount desc 
limit 1;

create view min_income as
select * from income_record
order by amount asc 
limit 1;

create view gre_avg as
select * from income_record 
where amount> (select avg(amount) from income_record);

create view max_records as
select * from income_record 
where amount= (select max(amount) from income_record);

create view business as
select * from taxpayer
where occupation ="Business Owner";