
create database B1;
use b1;

create table creator(
creator_id varchar(5) primary key  ,
creator_Name varchar (100) not null,
creator_email varchar(100) not null unique,
creator_phone varchar(15) not null unique,
creator_platform varchar(50) not null
);

create table studio(
studio_Id varchar(5) primary key ,
studio_Name varchar(100) not null,
studio_location varchar(100) not null,
hourly_price decimal (10,2) not null,
studio_status varchar(20) not null

);

create table livesession(
session_id int primary key auto_increment,
creator_id varchar(5) not null,
studio_id varchar(5) not null,
session_date date not null,
duration_hours int not null,
foreign key(creator_id) references creator(creator_id),
foreign key(studio_id ) references studio(studio_id)

);

create table payment(
payment_id int primary key auto_increment,
session_id int not null ,
payment_method varchar(50) not null,
payment_amount decimal(10,2) not null,
payment_date date not null,
foreign key(session_id ) references livesession(session_id)

);


insert into creator
values
('CR01','Nguyen Van A','a@live.com',0901111111,'Tiktok'),
('CR02','Tran Thi B','b@live.com',0902222222,'Youtube'),
('CR03','Le Minh C','c@live.com',0903333333,'Facebook'),
('CR04','Pham Thi D','d@live.com',0904444444,'Tiktok'),
('CR05','Vu Hoang E','e@live.com',0905555555,'Shopee live');

insert into studio
values
('ST01','StudioA','Ha Noi', 20.00,'available'),
('ST02','StudioB','HCM', 25.00,'available'),
('ST03','StudioC','Danang', 30.00,'Booked'),
('ST04','StudioD','Ha Noi', 22.00,'available'),
('ST05','StudioE','Can Tho', 18.00,'Maintenace');

insert into livesession(creator_id,studio_id,session_date,duration_hours)
values
('CR01','ST01','2025-05-01',3),
('CR02','ST02','2025-05-02',4),
('CR03','ST03','2025-05-03',2),
('CR01','ST04','2025-05-04',5),
('CR05','ST02','2025-05-05',1);

insert into payment(session_id,payment_method,payment_amount,payment_date)
values
(1,'cash',60.00,'2025-05-01'),
(2,'credit card',100.00,'2025-05-02'),
(3,'bank transfer',60.00,'2025-05-03'),
(4,'credit card',110.00,'2025-05-04'),
(5,'cash',25.00,'2025-05-05');


update creator
set creator_platform ='Youtube'
where creator_id ='CR03';

update studio
set studio_status ='Available',
hourly_price = hourly_price*0.9
where studio_Id= 'ST05';

delete from payment
where payment_date <'2025-05-03';

delete from payment
where payment_method='cash';

select *from studio
where studio_status='Available' and hourly_price >20;

select creator_name, creator_phone from creator
where creator_platform ='TikTok';

select * from studio
order by studio_id, studio_name, hourly_price desc;

select *from payment
where payment_method ='Credit card' 
limit  3;
 
 select creator_id,creator_name from creator
 limit 2 offset 2;
 
 select livesession.session_id ,creator.creator_name,studio.studio_name,livesession.duration_hours,payment.payment_amount
 from livesession
 join creator on livesession.session_id = creator_id
 join payment on payment.payment_amount
 
 select studio_name from studio
 where  
 