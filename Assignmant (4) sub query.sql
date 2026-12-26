create database companydb;
use companydb;
--------------------------------------
select c.company_name, t.avg_price from company c
join (
select company_id, avg(price) as avg_price from items i 
group by company_id) as t
on c.company_id=t.company_id;
---------------------------------------
select c.company_name, t.avg_price from company c
join (
select company_id, avg(price) as avg_price from items
group by company_id)as t
on c.company_id=t.company_id
where t.avg_price > (select avg(price) from items);
------------------------------------------------
select item_id,item_name,price,company_id from items
where price>(select avg(price) from items);
------------------------------------------------
select e.emp_id,e.emp_fname,e.emp_lname,d.dept_code from employees e
join departments d
on e.emp_dept=d.dept_code
where dept_budget >(select avg(dept_budget)from departments);
-------------------------------------------------
select d.dept_code,d.dept_name from departments d
join employees e
on e.emp_dept=d.dept_code
group by dept_code
having count(emp_dept)>
(select avg(total) from
(select count(e.emp_dept) as total from departments d
left join employees e
on d.dept_code=e.emp_dept
group by d.dept_code)as t
);
------------------------------------------------
select i.* from items i
join (select company_id,avg(price) as avg_price from items group by company_id) as t
on i.company_id=t.company_id
where price < avg_price;
------------------------------------------------
select d.dept_code,d.dept_name,t.total_emp from departments d
join
(select dept_code,count(emp_id) as total_emp from departments d
join employees e 
on d.dept_code=e.emp_dept
group by d.dept_code) as t
on t.dept_code=d.dept_code
having total_emp=1;
---------------------------------------------------
select c.company_name,avg(i.price) as avg_price from company c
join items i 
on c.company_id=i.company_id
group by c.company_name
having avg_price<
(select avg(price) from items);
---------------------------------------------------
select emp_id,emp_fname,emp_lname,dept_code,dept_budget from employees e
join departments d
on e.emp_dept=d.dept_code
where dept_budget<
(select avg(dept_budget) as avg_budget from departments)
------------------------------------------------------- 


