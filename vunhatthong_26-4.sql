use quanly_db;

-- buổi 2 
select *
from products 
where category  = N'thực phẩm' and (price BETWEEN 10 AND 50) and stock <> 0;

select *
from customers 
where full_name like 'Nguyễn%' and address = 'hà nội';

select o.id, o.order_date, o.`status`, c.full_name
from orders os
join customers c 
on o.customer_id = c.customer_id
order by o.order_date desc;

select  c.full_name, o.order_date, p.product_name, od.quantity,p.price
from customers c
join orders o 
on c.customer_id = o.customer_id
join order_details od 
on o.id = od.order_id
join products p 
on od.product_id = p.id;
    
select c.customer_id, c.full_name, c.phone, c.address, c.customer_type
from customers c
left join orders o on c.customer_id = o.customer_id
where o.id is null;
