use companydb;
-------------------------------
with avg_item as ( select avg(price) as avg_price from items)
select i.item_name from items i
join avg_item a
on i.price > a.avg_price;
---------------------------------------
with total_item as (select company_id,count(item_id) as total_items from items group by company_id)
select company_name, total_items from company c
join total_item t
on c.company_id=t.company_id;
----------------------------------------
with avg_company as (select company_id,avg(price) as avg_price from items group by company_id)
select c.* from company c
join avg_company a
on c.company_id=a.company_id
where a.avg_price>2000;
----------------------------------------
with new_t as (select e.*,d.* from employees e join departments d on e.emp_dept=d.dept_code )
select concat(emp_fname,'',emp_lname) as full_name,dept_name as department_name
from new_t ;
---------------------------------------
with budget as (select avg(dept_budget) as avg_budget from departments )
select d.* from departments d
join budget b 
on dept_budget> avg_budget;
---------------------------------------
with total_emp as (select emp_dept,count(emp_id) as tot from employees group by emp_dept)
select * from departments d
join total_emp t 
on t.tot>1;
--------------------------------------------
with avg_item as (select item_id,avg(price) as avg_item from items group by item_id) 
select * from company
join avg_item a
on avg_item< (select avg(price) from items)
--------------------------------------------- 
 
 