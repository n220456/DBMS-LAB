select * from income_record;
select * from financial_year;
select * from income_category;

ALTER TABLE income_record 
drop column category_name,
drop column financial_year;

ALTER TABLE income_record
ADD COLUMN category_id int,
ADD COLUMN year_id int;

ALTER TABLE income_record ADD CONSTRAINT income_tax
FOREIGN KEY(taxpayer_id)
REFERENCES taxpayer(taxpayer_id);

ALTER TABLE income_record ADD CONSTRAINT income_cat
FOREIGN KEY(category_id)
REFERENCES income_category(category_id);

ALTER TABLE income_record ADD CONSTRAINT income_year
FOREIGN KEY(year_id)
REFERENCES financial_year(year_id);

UPDATE income_record 
set category_id=1 
WHERE income_id=1001;

UPDATE income_record 
set category_id=2
WHERE income_id=1002;

UPDATE income_record 
set category_id=3
WHERE income_id=1003;

UPDATE income_record 
set category_id=4
WHERE income_id=1004;

UPDATE income_record 
set category_id=5 
WHERE income_id=1005;

UPDATE income_record 
set category_id=6
WHERE income_id=1006;

-- yearid 
UPDATE income_record 
set year_id=1 
WHERE income_id=1001;

UPDATE income_record 
set year_id=2
WHERE income_id=1002;

UPDATE income_record 
set year_id=3
WHERE income_id=1003;

UPDATE income_record 
set year_id=4
WHERE income_id=1004;

UPDATE income_record 
set year_id=5 
WHERE income_id=1005;

UPDATE income_record 
set year_id=6
WHERE income_id=1006;
 












