select * from income_record;
select * from income_category;

INSERT INTO income_record (income_id, taxpayer_id, income_source, amount, received_date, category_id,year_id)
VALUES (1007,107,"AI",1200000,"2026-03-31",20,7);

SELECT * FROM taxpayer;

DELETE FROM taxpayer
WHERE taxpayer_id=101;

DELETE FROM income_category
WHERE category_id=4;

-- task3
select * from taxpayer;
select * from income_record;
select * from financial_year;
select * from income_category;

select DISTINCT(occupation) from taxpayer;

select DISTINCT(category_name) from income_category;

select DISTINCT(year_label) from financial_year;

select DISTINCT(income_source) from income_record;




