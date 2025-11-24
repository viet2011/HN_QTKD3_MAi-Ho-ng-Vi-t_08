create database HotelManagement;
use HotelManagement;
create table Customers (
CustomerId varchar(10) primary key,
FullName varchar(100) not null,
IdentityCard varchar(20) unique not null ,
PhoneNumber varchar(15)
);
create table rooms (
RoomId varchar(10) primary key ,
RoomType ENUM('Standard', 'VIP', 'Suite'),
Price DECIMAL(10, 2),
Capacity int
);
create table bookings (
CustomerId varchar(10) references customer,
RoomId varchar(10) references rooms,
CheckInDate  DATE,
CheckOutDate DATE, 
Deposit DECIMAL(10, 2), 
primary key (CustomerId, RoomId) 

);
insert into customers (customerId,FullName,IdentityCard,PhoneNumber)
values 
('KH001', 'Nguyen Van Hung', '123456789', '0901111111'),
('KH002', 'Tran Thi Mai', '987654321', '0902222222'),
('KH003', 'Le Van Long', '111222333', '0903333333'),
('KH004', 'Pham Thi Lan', '444555666', '0904444444'),
('KH005', 'Hoang Van Dat', '777888999', '0905555555');
insert into rooms (RoomId,RoomType,Price,Capacity)
values
('P101', 'Standard', 500.00, 2),
('P102', 'Standard', 500.00, 2),
('P201', 'VIP', 1000.00, 4);
insert into bookings (CustomerId,RoomId,CheckInDate,CheckOutDate,Deposit)
values 
('KH001', 'P101', '2023-12-01', '2023-12-05', 200.00),
('KH001', 'P201', '2023-12-10', '2023-12-12', 500.00),
('KH002', 'P102', '2023-12-05', '2023-12-08', 200.00),
('KH003', 'P201', '2023-12-15', '2023-12-20', 500.00),
('KH004', 'P101', '2023-12-20', '2023-12-25', 100.00),
('KH004', 'P102', '2023-12-25', '2023-12-28', 100.00),
('KH005', 'P201', '2023-12-28', '2024-01-02', 600.00);

Update rooms
Set price = 1200.00
where roomid = 'P201'; 
Update bookings 
Set checkindate= '2023-12-06'
where Customerid='KH001' and Roomid='P101'				
delete from bookings 
where customerid= 'KH004' 
and Roomid= 'P102';
Select RoomId, Price, Capacity from rooms 
 where roomtype='Standard' ; 
select FullName, PhoneNumber from  customer
where phonenumber='090';
select CustomerId, RoomId, Deposit from bookings
where deposit > 400;
select fullname from customers 
where fullname like '%Van%' ;
select * from bookings 
 order by checkindate asc ;
select 