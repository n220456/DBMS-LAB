use taxationdb;
select * from taxpayer;
insert into taxpayer(taxpayer_id, pan_number, full_name, date_of_birth, occupation, annual_income, email, is_active)
values
(107,"DFGHJ45HK","vaishnavi",'1980-11-07',"PsuOfficer",1000000.00,"vaishu@gmail.com",TRUE);

update taxpayer
set annual_income=950000 
where taxpayer_id=101;

update taxpayer
set occupation="Software Engineer" 
where taxpayer_id=105;

update taxpayer
set is_active=true
where taxpayer_id=106;

delete from taxpayer
where taxpayer_id=107;

select * from income_category;

insert into income_category (category_id, category_name, description, taxable)
values
(7,"Rental Income","income received from a house pr appartment",0);