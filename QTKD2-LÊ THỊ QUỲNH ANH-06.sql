create database CarRentalDB;
use CarRentalDB;
create table Customers(
   customer_id int primary key auto_increment,
   customer_name varchar(100) not null,
   email varchar(100) unique,
   phone varchar(15),
   address varchar(255)
   );
create table Cars(
   car_id int primary key auto_increment,
   model varchar(100),
   brand varchar(50),
   daily_rate decimal(10,2),
   car_status varchar(20)
   );
create table Rentals(
   rental_id int primary key auto_increment,
   customer_id int,
   car_id  int,
   foreign key (customer_id) references Customers(customer_id),
   foreign key (car_id) references Cars(car_id),
   rental_date date,
   return_date date
   );

-- CÂU 2 THÊM DỮ LIỆU --
insert into Customers(customer_name,email,phone,address) values
('Nguyen Van An', 'an.nguyen@email.com', '0901111111', 'Ha Noi'),
('Tran Thi Binh', 'binh.tran@email.com', '0902222222', 'TP HCM'),
('Le Van Cuong', 'cuong.le@email.com', '0903333333', 'Da Nang'),
('Pham Thi Dung', 'dung.pham@email.com', '0904444444', 'Ha Noi'),
('Hoang Van Em', 'em.hoang@email.com', '0905555555', 'Can Tho'),
('Do Thi Hoa', 'hoa.do@email.com', '0906666666', 'Hai Phong'),
('Vu Van Giang', 'giang.vu@email.com', '0907777777', 'Quang Ninh'),
('Bui Thi Hang', 'hang.bui@email.com', '0908888888', 'Ha Noi'),
('Ngo Van Hung', 'hung.ngo@email.com', '0909999999', 'Nghe An'),
('Trinh Thi Khoi', 'khoi.trinh@email.com', '0910000000', 'TP HCM');

insert into Cars(model,brand,daily_rate,car_status) values
('Toyota Vios', 'Toyota', 800000, 'Rented'),
('Honda City', 'Honda', 850000, 'Rented'),
('Mazda 3', 'Mazda', 900000, 'Rented'),
('Hyundai Accent', 'Hyundai', 750000, 'Rented'),
('Kia Cerato', 'Kia', 800000, 'Rented'),
('VinFast Lux A', 'VinFast', 1200000, 'Rented'),
('Toyota Camry', 'Toyota', 1500000, 'Rented'),
('Mercedes C300', 'Mercedes', 2500000, 'Rented'),
('Ford Ranger', 'Ford', 1000000, 'Rented'),
('Kia Morning', 'Kia', 500000, 'Maintenance');

insert into Rentals(customer_id,car_id,rental_date,return_date) values
(1, 1, '2024-01-10', '2024-01-12'),
(2, 2, '2024-01-11', '2024-01-13'),
(3, 3, '2024-01-12', '2024-01-15'),
(4, 4, '2024-01-13', '2024-01-16'),
(5, 5, '2024-01-14', '2024-01-18'),
(6, 6, '2024-01-15', '2024-01-20'),
(7, 7, '2024-01-16', '2024-01-22'),
(8, 8, '2024-01-17', '2024-01-25'),
(9, 9, '2024-01-18', '2024-01-28'),
(10, 10, '2023-12-01', '2023-12-05');

-- CÂU 3 CẬP NHẬT DỮ LIỆU --
set sql_safe_updates = 0;
update Cars
set daily_rate = '1600000'
where model = 'Toyota Camry';
update Rentals 
set return_date = '2024-01-15'
where rental_id = '1';

-- CÂU 4 CẬP NHẬT DỮ LIỆU --
delete from Rentals
where rental_date < '2024-01-01';
delete from Cars
where model ='Kia Morning';

-- CÂU 5 TRUY VẤN CƠ BẢN --
select * from Cars
where brand ='Toyota';
select*from Customers
where address like '%Noi%';
select*from Cars
where daily_rate >'1000000';
select*from Cars
order by daily_rate DESC;
select*from Rentals
order by rental_date DESC
limit 5;

-- CÂU 6 TRUY VẤN NHIỀU BẢNG --
select c.customer_name, car.model, car.daily_rate, r.rental_date
from Rentals r
join Customers c on r.customer_id = c.customer_id
join Cars car on r.car_id = car.car_id;
select c.customer_name,car.model
from Rentals r
join Customers c on r.customer_id = c.customer_id
join Cars car on r.car_id = car.car_id
where c.customer_name = 'Nguyen Van An';
select c.customer_name,car.model
from Rentals r
join Customers c on r.customer_id = c.customer_id
join Cars car on r.car_id = car.car_id
where r.return_date > '2024-01-20';
select car.model, c.customer_name
from Rentals r
join Cars car on r.car_id = car.car_id
join Customers c on r.customer_id = c.customer_id
where car.brand = 'Kia';

-- CÂU 7 TRUY VẤN GOM NHÓM --
select brand, COUNT(*) AS so_luong_xe
from Cars
group by brand;
select AVG(daily_rate) AS gia_thue_trung_binh
from Cars;
select brand, COUNT(*) AS so_luong
from Cars
group by brand
having COUNT(*) >= 2;