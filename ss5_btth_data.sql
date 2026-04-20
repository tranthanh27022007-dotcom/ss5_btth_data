create database btthss5;
use btthss5;
drop table orders;

create table orders (
	id int primary key auto_increment,
    user_id int ,
    total_amount decimal(16,0) check (total_amount > 0),
    status_orders varchar(50) not null,
    note varchar(2908)
) ;
INSERT INTO orders (user_id, total_amount, status_orders, note) VALUES
(101, 2500000, 'PAID', 'giao gấp cho khách VIP'),
(NULL, 3000000, 'PAID', 'đơn hệ thống'),
(102, 4500000, 'SHIPPED', 'xử lý gấp'),
(NULL, 4800000, 'PAID', 'auto generate'),
(103, 2100000, 'PROCESSING', 'gấp nhẹ'),
(NULL, 3900000, 'PAID', 'đơn test hệ thống'),
(104, 3000000, 'CANCELLED', 'gấp nhưng đã hủy'),
(NULL, 4000000, 'CANCELLED', 'auto nhưng hủy'),
(105, 1000000, 'PAID', 'gấp nhưng quá nhỏ'),
(NULL, 6000000, 'PAID', 'auto nhưng quá lớn'),
(106, 3000000, 'PAID','bình thường'),
(107, 3500000, 'SHIPPED', 'không có gì đặc biệt'),
(NULL, 7000000, 'PAID', 'auto lớn bất thường'),
(108, 3000000, 'CANCELLED', 'gấp cực'),
(109, 2200000, 'PAID', 'gấp xử lý ngay'),
(NULL, 4100000, 'PROCESSING', 'auto urgent'),
(110, 5000000, 'PAID', 'gấp cuối ngày'),
(NULL, 2000000, 'SHIPPED', 'đơn hệ thống'),
(111, 4300000, 'PAID', 'gấp nhanh'),
(NULL, 2600000, 'PROCESSING', 'auto order');

select * from orders
where (total_amount between 2000000 and 5000000 and status_orders != 'CANCELLED' and note like '%gấp%') or user_id is NULL;
select *,
	case 
		when total_amount > 4000000 then 'nguy hiểm'
        else 'bình thường'
	end as Alert_Level 
from orders;

select * from orders 
order by total_amount DESC
limit 20  offset 40;


