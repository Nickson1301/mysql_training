use sql_practice;
select * from employees;
select * from customers;
select * from orders;


select employee_id,first_name,last_name,salary 
from employees 
where salary >(select avg(salary) 
from employees);


SELECT *
FROM customers c
WHERE c.customer_id  IN (
    SELECT o.customer_id
    FROM orders o
);

SELECT *
FROM customers c
WHERE c.customer_id not IN (
    SELECT o.customer_id
    FROM orders o
);

select * from employees e where e.salary >
(select max(salary) from employees  where department ='hr' ) order by salary desc;

select * from orders;

select * from orders where amount>
(select avg(amount) from orders) order by amount asc;

select * from employees where department not in ('finance') and salary in (select salary from employees where department='finance');

select * from customers c where c.customer_id in
(select customer_id from orders where amount>4000);

select * from employees where salary =(select salary from employees order by salary desc limit 1 offset 1);

select *
from employees
where hire_date > (
    select max(hire_date)
    from employees
    where department = 'hr'
);

select c.*
from customers c
where c.customer_id in (
    select o.customer_id
    from orders o
    where year(o.order_date) = 2025
);

#group by

select department, count(*) as employee_count
from employees
group by department;

select department, sum(salary) as total_salary
from employees
group by department;

select department, avg(salary) as avg_salary
from employees
group by department;

select country, count(*) as customer_count
from customers
group by country;

select customer_id, sum(amount) as total_amount
from orders
group by customer_id;

select status, count(*) as order_count
from orders
group by status;

select department, max(salary) as max_salary
from employees
group by department;

select year(order_date) as year, min(amount) as min_amount
from orders
group by year(order_date);

select department, avg(salary) as avg_salary
from employees
group by department
having avg(salary) > 70000;

select customer_id, count(*) as order_count
from orders
group by customer_id
having count(*) > 1;

select country, count(*) as customer_count
from customers
group by country
having count(*) > 2;

select department, sum(salary) as total_salary
from employees
group by department
having sum(salary) > 200000;

select customer_id, sum(amount) as total_amount
from orders
group by customer_id
having sum(amount) > 5000;

select status, count(*) as order_count
from orders
group by status
having count(*) > 3;

select customer_id, sum(amount) as total_amount
from orders
group by customer_id
having sum(amount) > (
    select avg(total)
    from (
        select sum(amount) as total
        from orders
        group by customer_id
    ) as customer_totals
);


select department, avg(salary) as avg_salary
from employees
group by department
having avg(salary) > (
    select avg(salary)
    from employees
);

select e.*
from employees e
where e.salary > (
    select avg(e2.salary)
    from employees e2
    where e2.department = e.department
);

select customer_id, count(*) as order_count
from orders
group by customer_id
having count(*) > (
    select avg(order_count)
    from (
        select count(*) as order_count
        from orders
        group by customer_id
    ) as customer_order_counts
);

select department, sum(salary) as total_salary
from employees
group by department
order by total_salary desc
limit 1;

select c.*
from customers c
join orders o on c.customer_id = o.customer_id
where o.amount = (
    select max(amount)
    from orders
);