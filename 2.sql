create database shopApp;
use shopApp;

create table customers (
    id int primary key auto_increment,
    full_name varchar(100) not null,
    phone varchar(15) unique,
    address varchar(200),
    customer_type varchar(10) default 'Normal'
);

create table products (
    id int primary key auto_increment,
    product_name varchar(150) not null,
    category varchar(50),
    price decimal(10,2) check (price >= 0),
    stock int check (stock >= 0)
);

create table orders (
    id int primary key auto_increment,
    customer_id int,
    order_date date,
    status varchar(20),
    foreign key (customer_id) references customers(id)
);

create table order_details (
    id int primary key auto_increment,
    order_id int,
    product_id int,
    quantity int check (quantity > 0),
    total_price decimal(10,2),
    foreign key (order_id) references orders(id),
    foreign key (product_id) references products(id)
);

insert into customers (full_name, phone, address, customer_type) 
values
('Nguyễn Minh Anh','0901111111','Hà Nội','VIP'),
('Trần Quốc Bảo','0902222222','TP.HCM','Normal'),
('Lê Thu Hà','0903333333','Đà Nẵng','VIP'),
('Phạm Gia Huy','0904444444','Hải Phòng','Normal'),
('Đỗ Ngọc Linh','0905555555','Huế','Normal'),
('Võ Thanh Tùng','0906666666','Cần Thơ','Normal'), 
('Bùi Khánh Vy','0907777777','Quảng Ninh','Normal'); 

insert into products (product_name, category, price, stock) 
values
('iPhone 15 Pro','Điện tử',28000000,8),
('Samsung Galaxy S23','Điện tử',21000000,6),
('Tai nghe AirPods 3','Điện tử',4500000,0), 
('Áo thun basic','Thời trang',199000,60),
('Quần jean slimfit','Thời trang',499000,35),
('Giày sneaker trắng','Thời trang',950000,25),
('Bánh tiramisu','Đồ ăn',120000,40),
('Trà sữa trân châu','Đồ ăn',45000,70),
('Cà phê đen đá','Đồ ăn',30000,90),
('Balo laptop','Thời trang',350000,15);

insert into orders (customer_id, order_date, status) 
values
(1,'2025-03-01','completed'),
(2,'2025-03-02','completed'),
(3,'2025-03-03','cancelled'),
(1,'2025-03-04','completed'),
(4,'2025-03-05','completed');

insert into order_details (order_id, product_id, quantity, total_price) 
values
(1,1,1,28000000),
(1,4,2,398000),

(2,2,1,21000000),
(2,8,2,90000),


(3,3,1,4500000),
(3,7,1,120000),

(4,5,1,499000),
(4,6,1,950000),
(4,9,2,60000),

(5,10,1,350000),
(5,7,2,240000),
(5,8,1,45000);

select product_name, 
	   price, stock
from products
where category = 'Nước giải khát'
and price 
between 10000 and 50000
and stock > 0;

select full_name, phone, address
from customers
where full_name like 'Nguyễn%'
or address = 'Hà Nội';

select orders.id,
       orders.order_date,
       orders.status,
       customers.full_name
from orders
join customers
on orders.customer_id = customers.id
order by orders.order_date desc;

select customers.full_name,
       orders.order_date,
       products.product_name,
       order_details.quantity,
       products.price
from order_details
join orders
on order_details.order_id = orders.id
join customers
on orders.customer_id = customers.id
join products
on order_details.product_id = products.id;

select *
from customers
where id not in (
    select customer_id
    from orders
);