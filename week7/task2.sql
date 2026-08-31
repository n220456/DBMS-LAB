use taxationdb;
select * from taxpayer;
select * from income_record;
select * from income_category;
select * from financial_year;

-- 1.
create view atleast_one_record as
select * from taxpayer 
where taxpayer_id in (select distinct(taxpayer_id) from income_record);

select distinct(taxpayer_id) from income_record;

-- 2.
create view business_cate as
select t.* from taxpayer t
join income_record i_r
on t.taxpayer_id=i_r.taxpayer_id
join income_category i_c
on i_r.category_id=i_c.category_id
where i_c.category_name="Business";

-- 3.
create view f2025_2026 as
select i_r.* from income_record i_r
join financial_year f
on i_r.year_id= f.year_id
where year_label="2025-2026";

-- 4.
create view bus_mingre as
select * from income_record
where amount>(select min(amount) from income_record 
where income_source="Business");

-- 5.
create view sal_maxless as
select * from income_record
where amount<(select max(amount) from income_record 
where income_source="Salary");













