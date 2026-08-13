create database e_commerce;
use e_commerce;
create table ecom_detail (order_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    email VARCHAR(100),
    phone VARCHAR(15),
    city VARCHAR(50),

    product_id INT,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    quantity INT,

    total_amount DECIMAL(10,2),
    order_date DATE,
    payment_method VARCHAR(30),
    payment_status VARCHAR(20),
    order_status VARCHAR(20)
);
insert into ecom_detail values(1001,'Arun','arun@gmail.com','9876543210','Chennai',101,'Laptop','Electronics',55000,1,55000,'2026-07-01','UPI','Paid','Delivered'),
(1002,'Priya','priya@gmail.com','9876543211','Coimbatore',102,'Mobile','Electronics',25000,2,50000,'2026-07-02','Card','Paid','Shipped'),
(1003,'Rahul','rahul@gmail.com','9876543212','Madurai',103,'Shoes','Fashion',3000,1,3000,'2026-07-03','Cash','Pending','Processing'),
(1004,'Divya','divya@gmail.com','9876543213','Salem',104,'Headphones','Electronics',2000,3,6000,'2026-07-04','UPI','Paid','Delivered'),
(1005,'Karthik','karthik@gmail.com','9876543214','Trichy',105,'Watch','Accessories',4500,2,9000,'2026-07-05','Card','Paid','Delivered'),
(1006,'Anitha','anitha@gmail.com','9876543215','Erode',106,'Tablet','Electronics',18000,1,18000,'2026-07-06','UPI','Paid','Shipped'),
(1007,'Vijay','vijay@gmail.com','9876543216','Tirunelveli',107,'Keyboard','Electronics',1200,2,2400,'2026-07-07','Cash','Paid','Delivered'),
(1008,'Meena','meena@gmail.com','9876543217','Vellore',108,'Mouse','Electronics',800,3,2400,'2026-07-08','Card','Paid','Delivered'),
(1009,'Suresh','suresh@gmail.com','9876543218','Chennai',109,'Backpack','Accessories',1500,2,3000,'2026-07-09','UPI','Pending','Processing'),
(1010,'Lakshmi','lakshmi@gmail.com','9876543219','Madurai',110,'Power Bank','Electronics',2200,1,2200,'2026-07-10','Card','Paid','Delivered'),
(1011,'Ajay','ajay@gmail.com','9876543220','Coimbatore',111,'Smart Watch','Electronics',7000,1,7000,'2026-07-11','UPI','Paid','Delivered'),
(1012,'Nisha','nisha@gmail.com','9876543221','Salem',112,'Jeans','Fashion',1800,2,3600,'2026-07-12','Cash','Paid','Shipped'),
(1013,'Ramesh','ramesh@gmail.com','9876543222','Erode',113,'T-Shirt','Fashion',900,4,3600,'2026-07-13','Card','Paid','Delivered'),
(1014,'Keerthi','keerthi@gmail.com','9876543223','Trichy',114,'Book','Books',650,5,3250,'2026-07-14','UPI','Paid','Delivered'),
(1015,'Prakash','prakash@gmail.com','9876543224','Vellore',115,'Printer','Electronics',9500,1,9500,'2026-07-15','Card','Pending','Processing'),
(1016,'Deepa','deepa@gmail.com','9876543225','Chennai',116,'Speaker','Electronics',3500,2,7000,'2026-07-16','UPI','Paid','Delivered'),
(1017,'Gokul','gokul@gmail.com','9876543226','Madurai',117,'Monitor','Electronics',12000,1,12000,'2026-07-17','Cash','Paid','Delivered'),
(1018,'Pooja','pooja@gmail.com','9876543227','Coimbatore',118,'Camera','Electronics',45000,1,45000,'2026-07-18','Card','Paid','Shipped'),
(1019,'Hari','hari@gmail.com','9876543228','Salem',119,'Mixer','Home Appliances',3200,1,3200,'2026-07-19','UPI','Paid','Delivered'),
(1020,'Sneha','sneha@gmail.com','9876543229','Erode',120,'Iron Box','Home Appliances',1800,2,3600,'2026-07-20','Cash','Pending','Cancelled'),
(1021,'Manoj','manoj@gmail.com','9876543230','Trichy',121,'Fan','Home Appliances',2500,2,5000,'2026-07-21','Card','Paid','Delivered'),
(1022,'Kavya','kavya@gmail.com','9876543231','Vellore',122,'AC','Home Appliances',38000,1,38000,'2026-07-22','UPI','Paid','Shipped'),
(1023,'Bala','bala@gmail.com','9876543232','Chennai',123,'Refrigerator','Home Appliances',42000,1,42000,'2026-07-23','Card','Paid','Delivered'),
(1024,'Revathi','revathi@gmail.com','9876543233','Madurai',124,'Washing Machine','Home Appliances',27000,1,27000,'2026-07-24','UPI','Paid','Processing'),
(1025,'Senthil','senthil@gmail.com','9876543234','Coimbatore',125,'Office Chair','Furniture',6500,2,13000,'2026-07-25','Cash','Paid','Delivered'),
(1026,'Aarthi','aarthi@gmail.com','9876543235','Salem',126,'Study Table','Furniture',8500,1,8500,'2026-07-26','Card','Paid','Delivered'),
(1027,'Kiran','kiran@gmail.com','9876543236','Erode',127,'Water Bottle','Accessories',500,6,3000,'2026-07-27','UPI','Paid','Delivered'),
(1028,'Mohan','mohan@gmail.com','9876543237','Trichy',128,'Bluetooth Earbuds','Electronics',2800,2,5600,'2026-07-28','Card','Pending','Processing'),
(1029,'Reshma','reshma@gmail.com','9876543238','Vellore',129,'Calculator','Stationery',700,3,2100,'2026-07-29','Cash','Paid','Delivered'),
(1030,'Saravanan','saravanan@gmail.com','9876543239','Chennai',130,'Gaming Laptop','Electronics',85000,1,85000,'2026-07-30','UPI','Paid','Delivered');

select * from ecom_detail;

# customer name in uppercase
select upper(customer_name) from ecom_detail;

# product name in propercase
select concat(upper(left(product_name,1)),lower(substring(product_name,2))) from ecom_detail;

#display all order with customer name
select order_id,customer_name,product_id,product_name from ecom_detail;

# product name along with their categories
select product_name,category from ecom_detail;

# total sales amount for every order
select sum(price) as total_sales from ecom_detail;

#order placed during the current month
select * from ecom_detail where month(order_date)=month(current_date());

#customer have not placed any order
select * from ecom_detail where order_status='cancelled' or 'null';

#catogory_wise total sales
select category,sum(price) as total_sales from ecom_detail group by category;

#category_wise average price of product
select category,avg(price) as avg_price from ecom_detail group by category;

#category_wise costliest product
select category,max(price) as costliest from ecom_detail group by category;

#category_wise cheapest product
select category,min(price) as cheapest from ecom_detail group by category;

#customer who have placed more then 5 order
select * from ecom_detail where quantity > 5;

#city_wise customer count
select city,count(*) from ecom_detail group by city;

#mothly sales summery
select monthname(order_date) as month ,count(product_id) as total_order, sum(total_amount) as total_sales  from ecom_detail group by monthname(order_date),month(order_date) order by month(order_date);

#order status based on order amount
select order_id,total_amount,   case when total_amount > (select avg(total_amount) from ecom_detail) then 'High value' when total_amount = (select avg(total_amount) from ecom_detail) then 'midium value' else 'low value' end as ordered_status from ecom_detail;

#product that never ordered
select product_id,product_name  from ecom_detail where order_id = 'null';

#sales report for every customer
select customer_name, count(order_id) as total_order , sum(total_amount) as total_sales, avg(total_amount) as avg_sales from ecom_detail group by customer_name;

# product perfomence report
select product_name,count(order_id) as total_order , sum(total_amount) as total_sales, avg(total_amount) as avg_sales from ecom_detail group by product_name;
 
#management dashboard showing total customer,product,orders and revenue
select count(distinct customer_name) as total_customers,count( distinct product_name) as total_products, count(order_id) as total_order , sum(total_amount) as total_revenue from ecom_detail;

