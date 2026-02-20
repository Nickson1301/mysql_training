use classicmodels;
select * from customers;
select * from employees;
select * from orders;
select * from orderdetails;


select ordernumber from orders where customerNumber='363';

#inner join
select c.customername,c.city,c.customernumber,o.ordernumber
from customers c inner join orders o on c.customernumber=o.customernumber;

select c.customernumber,o.status,c.customername,o.orderdate,c.creditLimit as orderamount 
from customers c inner join orders o on c.customernumber=o.customernumber
where o.status='shipped';

select c.customername,c.customernumber,o.ordernumber,o.orderdate
from customers c inner join orders o on c.customernumber=o.customernumber
where year(o.orderdate)=2005;

select c.customername, sum(od.quantityOrdered*od.priceEach) as total_order_amount 
from customers c 
inner join orders o using (customernumber)
inner join orderdetails od using (ordernumber) 
group by c.customerNumber ;


/*select od.*,c.city
from orderdetails od 
inner join orders o using(orderNumber)
inner join customers c using (customerNumber)
group by od.orderNumber 
having sum(od.quantityOrdered*od.priceEach)>3000;*/
 
select od.*, c.country
from orderdetails od 
inner join orders o on od.ordernumber = o.ordernumber
inner join customers c on o.customernumber = c.customernumber
where od.ordernumber in (
    select ordernumber
    from orderdetails
    group by ordernumber
    having sum(quantityordered*priceeach) > 3000
);


#left join

select c.*,o.* from customers c
left join orders o using(customernumber);

select c.* from customers c
left join orders o using(customernumber) 
where o.ordernumber is null;

select c.customernumber,c.customerName,count(o.ordernumber) as count_of_order from customers c
left join orders o using(customernumber)
group by c.customerNumber;

select c.customername, sum(od.quantityOrdered*od.priceEach) as total_order_amount 
from customers c 
left join orders o using (customernumber)
left join orderdetails od using (ordernumber) 
group by c.customerNumber ;

#Right join

select c.*,o.* from customers c
right join orders o using(customernumber);

select c.customerName,o.* from customers c
right join orders o using(customernumber);

select c.customerName,o.* from customers c
right join orders o using(customernumber) where c.city is null;


#self join
 select concat(e.firstname,e.lastname) manager,
 concat(mgr.firstname,mgr.lastname) employee from employees e
 inner join employees mgr
 on e.employeenumber=mgr.reportsto;
 
 select concat(e.firstname,e.lastname) manager,
 concat(mgr.firstname,mgr.lastname) employee from employees e
 inner join employees mgr
 on e.employeenumber=mgr.reportsto
 group by manager;