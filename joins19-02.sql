 use classicmodels;
 select * from productlines;
 select productname,p.productline,textdescription from products p
 inner join productlines pl on p.productline = pl.productline;
 
 select o.ordernumber,o.status,sum(quantityOrdered*priceEach)
 as totalsales from orders o inner join orderdetails od
 on o.orderNumber = od.orderNumber group by o.orderNumber;
 
 select o.ordernumber,o.status,od.quantityOrdered,od.priceEach,o.orderDate,productName 
 from orders o inner join orderdetails od
 on o.orderNumber=od.orderNumber
 inner join products using (productcode)
 order by productname;
 
 select c.customernumber,customername,ordernumber,status
 from customers c left join orders o
 on c.customerNumber=o.customerNumber;
 /*where o.orderNumber is null;*/
 
 select employeenumber,customerNumber from customers 
 right join employees on salesrepemployeenumber=employeenumber;
 /*where customernumber is null*/
 
 select concat(e.firstname,e.lastname) manager,
 concat(mgr.firstname,mgr.lastname) employee from employees e
 inner join employees mgr
 on e.employeenumber=mgr.reportsto;
 
 select count(*) from orders cross join orderdetails;
 