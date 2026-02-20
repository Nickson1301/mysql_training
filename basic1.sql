use classicmodels;
select * from employees;
select firstname, lastname ,email from employees;
SELECT CONCAT(firstname, ' ', lastname) AS fullname, email
FROM employees;
select * from employees where reportsTo = 1002;
select * from employees where reportsTo != 1002;
select * from employees where reportsTo > 1056;
select * from employees where reportsTo is null;
select * from employees where reportsTo is not null;
select * from employees where jobtitle='sales rep';
select * from employees where jobtitle like 'sales%';
select * from employees where jobtitle like '%sales';
select * from employees where jobtitle like '%sales%';
select * from employees where jobtitle like '_____manager%';


select * from orders;
select distinct status from orders;
select * from orders where status in ('on hold','disputed','in process');
select * from orders where status not in ('on hold','disputed','in process');
select * from orders where orderdate between '2004-09-03' and '2004-09-10';
select * from orders where orderdate  >='2004-09-03' and orderdate <= '2004-09-10';
select * from orders where orderdate between '2004-09-03' and '2004-09-10' or status='cancelled';
select * from payments order by amount desc;

select * from orders where orderdate 
between '2004-09-03' and '2004-09-08' or status='cancelled' 
order by status asc,orderdate desc;

select * from orders where orderdate 
between '2004-09-03' and '2004-09-08' or status='cancelled' 
order by status asc,orderdate desc
limit 3 offset 2;

select * from employees limit 10 offset 2;

select * from employees order by employeenumber desc limit 10 ;