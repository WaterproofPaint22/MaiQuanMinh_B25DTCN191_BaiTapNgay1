create database baitap;
use baitap;

create table customers (
    id int primary key auto_increment,
    fullName varchar(100) not null,
    phone varchar(20),
    address varchar(255),
    customerType varchar(20) default 'Normal'
);

create table products (
    id int primary key auto_increment,
    productName varchar(100) not null,
    category varchar(50),
    price decimal(15, 2) not null,
    stock int default 0
);

create table orders (
    id int primary key auto_increment,
    customerId int,
    orderDate date,
    status varchar(20) default 'completed',
    foreign key (customerId) references customers(id)
);

create table orderDetails (
    id int primary key auto_increment,
    orderId int,
    productId int,
    quantity int not null,
    totalPrice decimal(15, 2),
    foreign key (orderId) references orders(id),
    foreign key (productId) references products(id)
);

insert into customers (fullName, phone, address, customerType) values
('Nguyen Van A', '0901111111', 'Hanoi', 'VIP'),
('Tran Thi B', '0902222222', 'HCMC', 'VIP'),
('Le Van C', '0903333333', 'Da Nang', 'Normal'),
('Pham Thi D', '0904444444', 'Hai Phong', 'Normal'),
('Hoang Van E', '0905555555', 'Can Tho', 'Normal'),
('Vu Thi F', '0906666666', 'Hue', 'Normal'),
('Dang Van G', '0907777777', 'Nha Trang', 'Normal');

insert into products (productName, category, price, stock) values
('Gao ST25', 'Thuc pham', 35000, 100),
('Nuoc mam Nam Ngu', 'Thuc pham', 40000, 50),
('Dau an Tuong An', 'Thuc pham', 50000, 60),
('Sua tuoi Vinamilk', 'Do uong', 35000, 200),
('Bia Tiger', 'Do uong', 330000, 150),
('Nuoc ngot Coca Cola', 'Do uong', 10000, 300),
('Bot giat OMO', 'Hoa pham', 120000, 80),
('Nuoc rua chen Sunlight', 'Hoa pham', 35000, 90),
('Giay ve sinh', 'Hoa pham', 45000, 120),
('Mi Hao Hao', 'Thuc pham', 4000, 0); 

insert into orders (customerId, orderDate, status) values
(1, '2024-10-01', 'completed'),
(2, '2024-10-02', 'completed'),
(3, '2024-10-03', 'completed'),
(4, '2024-10-04', 'completed'),
(5, '2024-10-05', 'cancelled');

insert into orderDetails (orderId, productId, quantity, totalPrice) values
(1, 1, 2, 70000),
(1, 4, 1, 35000),
(1, 7, 1, 120000), 
(2, 5, 2, 660000),
(2, 9, 1, 45000),
(3, 2, 3, 120000),
(3, 3, 1, 50000),
(4, 6, 5, 50000),
(4, 8, 2, 70000),
(5, 1, 1, 35000),
(5, 2, 1, 40000),
(5, 4, 2, 70000);

update products 
set stock = stock - 5 
where id = 1;