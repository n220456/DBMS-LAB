INSERT INTO income_record
(income_id, taxpayer_id, income_source, amount, received_date, category_id, year_id)
VALUES
(1007, 101, 'Salary',          55000.00, '2024-04-10', 1, 1),
(1008, 102, 'Business',        75000.00, '2024-05-15', 2, 1),
(1009, 103, 'Rent',            25000.00, '2024-06-05', 3, 2),
(1010, 101, 'Interest',         8500.00, '2024-07-20', 4, 2),
(1011, 104, 'Salary',          62000.00, '2024-08-10',  1, 3),
(1012, 105, 'Business',        90000.00, '2024-09-12',  2, 3),
(1013, 102, 'Rent',            30000.00, '2025-01-05',  3, 4),
(1014, 106, 'Interest',        12000.00, '2025-02-18',  4, 4),
(1015, 104, 'Freelance',       45000.00, '2025-03-22', 5, 5),
(1016, 103, 'Capital Gains',   80000.00, '2025-04-30', 6, 6);

use taxationdb;

select count(*) from income_record;

select sum(amount) from income_record;

select avg(amount) from income_record;

select max(amount) from income_record;

select min(amount) from income_record;

select category_id,count(*) from income_record
group by category_id;

select category_id,sum(amount) from income_record
group by category_id;

select category_id,avg(amount) from income_record
group by category_id;

select category_id,min(amount) from income_record
group by category_id;

select category_id,max(amount) from income_record
group by category_id;

select year_id,count(*) from income_record 
group by year_id;

select year_id,sum(amount) from income_record 
group by year_id;

select year_id,category_id,sum(amount) from income_record 
group by year_id,category_id;

select category_id,sum(amount) from income_record
group by category_id
having sum(amount)>1000000;

select category_id,avg(amount) from income_record
group by category_id
having avg(amount)>500000;

select year_id,count(*) from income_record 
group by year_id
having count(*)>3;

select category_id,sum(amount) from income_record
group by category_id
order by sum(amount) desc;

select category_id,sum(amount) from income_record
group by category_id
having sum(amount)>1000000
order by sum(amount) desc;

select category_id,sum(amount),avg(amount) from income_record
group by category_id;

select category_id,sum(amount) from income_record
group by category_id,year_id
order by sum(amount) desc limit 1;

select year_id,count(distinct(taxpayer_id)) from income_record
group by year_id;












