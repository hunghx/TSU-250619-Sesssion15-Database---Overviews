# Tạo CSDL
CreatE Database demo_csdl;
# chọn CSDL cần tạo bảng
use demo_csdL;
# Xóa CSDL
-- DROP database demo_CSDL;

-- public class Order {
--     private int orderId;
--     private String customerName ;
--     private String phoneNumber;
--     private String address;
--     private float orderAmount;
--     private OrderStatus status ; // Pending, Shipped, Delivered
create table `order`(
    -- columName datatype [constraint]
                        order_id int primary key auto_increment,
    -- customer_name varchar(100) not null,
--     phone_number char(11) not null unique,
--     address varchar(255) ,
                        customer_id int ,
                        order_amount float not null check(order_amount>0),
                        `status` enum('Pending', 'Shipped', 'Delivered') ,
                        foreign key (customer_id) references Customer(customer_id)
);

create table Customer(
                         customer_id int primary key auto_increment,
                         customer_name varchar(100) not null,
                         phone_number char(11) not null unique,
                         address varchar(255)
);

# DML : thao tác dữ liệu
-- INSERT
INSERT INTO Customer(customer_name, phone_number, address)
VALUES('Nguyen Van A', '0123456789', 'Hanoi'),
      ('Tran Thi B', '0987654321', 'HCM City'),
      ('Le Van C', '0112233445', 'Danang');

INSERT INTO Customer
values (null, 'Pham Thi) D', '0223344556', 'Hue');

-- Update
Update Customer set address = 'Dalat' where customer_id = 3;


-- Delete
Delete from Customer where customer_id = 4;

-- Lấy dữ liêu từ bảng
SELECT customer_id,customer_name from Customer;

-- WHere
-- lọc ất cả khách hàng có tên chứa chữ 'h'
select  * from Customer where customer_name like '%ấ%'; -- patttern
-- JOIN
select * from `order` o inner join Customer c on o.customer_id = c.customer_id;

-- Group by- nhóm

-- đém số đơn hàng theo từng khách hàng (chỉ giữu lại những khách hàng có số đơn hàng > 1)
select `order`.customer_id ,Customer.customer_name ,count(`order`.order_id) from `order` join Customer on `order`.customer_id = Customer.customer_id
group by customer_id
having  count(`order`.order_id) > 1;

select * from `order` order by order_amount desc limit 2 offset 1;

-- limit và offset sẽ làm tính năng phân trang cho các ứng dụng web

-- truy vấn lồng
# select trả về cái gì ? 1 bảng ảo (1 tập kết quả)

select 1; --  1 giá trị

# select * from Customer join where customer_id = (select 1);