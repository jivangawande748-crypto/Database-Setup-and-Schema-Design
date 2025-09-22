-- create Database 
create database ecommerce_db;
use ecommerce_db;

-- Customers Table
create table Customers(
customer_id int auto_increment primary key,
name varchar(100) not null,
email varchar(100) unique,
phone varchar(15),
address varchar(255)
);

insert into Customers (name, email, phone, address) values('Amit Sharma', 'amit@example.com', '9876543210', 'Mumbai');
insert into Customers (name, email, phone, address) values('Priya Verma', 'priy@example.com', '9123456780', 'Pune');
insert into Customers (name, email, phone, address) values('Rahul Patil', 'rahul@example.com', '9988776655', 'Nagpur');
insert into Customers (name, email, phone, address) values('Jivan Gawande', 'jivan@example.com', '9080706059', 'Buldana');

select * from Customers;

-- Products Table
create table Products(
products_id int auto_increment primary key,
product_name varchar(100) not null,
price decimal(10,2) not null,
stock int default 0
);

insert into Products (product_name, price, stock) values ('Laptop', 55000.00, 10);
insert into Products (product_name, price, stock) values ('Smartphone', 20000.00, 25);
insert into Products (product_name, price, stock) values ('Headphone', 1500.00, 50);
insert into Products (product_name, price, stock) values ('Keyboard', 8000.00, 30);

select * from Products;

-- Orders Table
create table Orders(
order_id int auto_increment primary key,
customer_id int,
order_data datetime default current_timestamp,
foreign key (customer_id) references Customers(customer_id)
);

insert into Orders (customer_id) values (1);
insert into Orders (customer_id) values (2);
insert into Orders (customer_id) values (1);
insert into Orders (customer_id) values (3);

select * from Orders;

-- Order_Details(Many-to-Many)
create table Order_Details(
order_details_id int auto_increment primary key,
order_id int,
products_id int,
quantity int not null,
foreign key (order_id) references Orders(order_id),
foreign key (products_id) references Products(products_id)
);

insert into Order_Details (order_id, products_id, quantity) values (1, 1, 1);
insert into Order_Details (order_id, products_id, quantity) values (1, 3, 2);
insert into Order_Details (order_id, products_id, quantity) values (2, 2, 1);
insert into Order_Details (order_id, products_id, quantity) values (3, 4, 1);
insert into Order_Details (order_id, products_id, quantity) values (3, 2, 1);

select * from Order_Details;