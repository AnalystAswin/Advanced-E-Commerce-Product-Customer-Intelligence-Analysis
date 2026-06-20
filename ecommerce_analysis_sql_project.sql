create database ecommerce_analysis;
use ecommerce_analysis;
create table coustmers(coustmer_id int primary key,coustmer_name varchar(50),city varchar(50));
create table products(product_id int primary key,product_name varchar(50),category varchar(50),price decimal(10,2));
create table orders(order_id int primary key,coustmer_id int,order_date date,foreign key(coustmer_id) references coustmers(coustmer_id));
create table order_items(order_item_id int primary key,order_id int,product_id int,quantity int,foreign key(order_id) references orders(order_id),foreign key(product_id) references products(product_id));
insert into coustmers values
(1,'Arun','Kochi'),
(2,'Meera','Trivandrum'),
(3,'Ravi','Kozhikode'),
(4,'Anjali','Kochi'),
(5,'Kiran','Trivandrum');
insert into products values
(101,'Laptop','Electronics',50000),
(102,'Mobile','Electronics',20000),
(103,'Shoes','Fashion',3000),
(104,'Watch','Accessories',2000),
(105,'Bag','Fashion',1500);
insert into orders values
(1,1,'2024-01-01'),
(2,2,'2024-01-03'),
(3,1,'2024-01-10'),
(4,3,'2024-01-15'),
(5,4,'2024-02-01');
insert into order_items values
(1,1,101,1),
(2,1,103,2),
(3,2,102,1),
(4,3,104,3),
(5,4,105,2),
(6,5,101,1);
select sum(p.price * oi.quantity)as total_revenue from order_items oi join products p on oi.product_id=p.product_id;
select c.coustmer_name,sum(p.price*oi.quantity)as total_spent from coustmers c join orders o on c.coustmer_id=o.coustmer_id join order_items oi on o.order_id=oi.order_id join products p on oi.product_id=p.product_id group by c.coustmer_name;
select p.product_name,sum(oi.quantity)as Total_Sold from order_items oi join products p on oi.product_id=p.product_id group by p.product_name order by total_sold desc limit 1;
select p.category,sum(p.price*oi.quantity)as Total_revenue from order_items oi join products p on oi.product_id=p.product_id group by category;
select p.category,sum(p.price*oi.quantity)as Total_revenue from order_items oi join products p on oi.product_id=p.product_id group by category order by Total_revenue desc limit 1;


