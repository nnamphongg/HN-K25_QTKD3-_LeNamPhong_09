-- Phần I : THIẾT KẾ VÀ KHỞI TẠO CSDL (20 điểm)
-- Câu 1. Tạo CSDL và các bảng (10 điểm)

create database restaurantdb;
use restaurantdb;

create table customers(
customer_id INT auto_increment primary key,
customer_name VARCHAR(100),
phone VARCHAR(15),
email VARCHAR(100),
loyalty_level VARCHAR(20)
);

create table dishes(
dish_id INT auto_increment primary key,
dish_name VARCHAR(100),
price DECIMAL(10, 2),
category VARCHAR(50)
);

create table orders(
order_id INT auto_increment primary key,
customer_id INT,
dish_id INT,
table_number INT,
order_date DATETIME,
quantity INT
);

-- Câu 2: Thêm dữ liệu (10 điểm)
insert into customers (customer_id, customer_name, phone, email, loyalty_level) values
('Nguyen Van An', '0901111111', 'an.nguyen@email.com', 'Gold'),
('Tran Thi Binh', '0902222222', 'binh.tran@email.com', 'Silver'),
('Le Van Cuong', '0903333333', 'cuong.le@email.com', 'New'),
('Pham Thi Dung', '0904444444', 'dung.pham@email.com', 'Gold'),
('Hoang Van Em', '0905555555', 'em.hoang@email.com', 'New'),
('Do Thi Hoa', '0906666666', 'hoa.do@email.com', 'Silver'),
('Vu Van Giang', '0907777777', 'giang.vu@email.com', 'Gold'),
('Bui Thi Hang', '0908888888', 'hang.bui@email.com', 'New'),
('Ngo Van Hung', '0909999999', 'hung.ngo@email.com', 'Silver'),
('Trinh Thi Khoi', '0910000000', 'khoi.trinh@email.com', 'New');

insert into dishes (dish_id, dish_name, price, category) values
('Nem Ran', 50000, 'Khai vi'),
('Salad Nga', 45000, 'Khai vi'),
('Pho Bo', 60000, 'Mon chinh'),
('Bun Cha', 65000, 'Mon chinh'),
('Com Rang Dua Bo', 70000, 'Mon chinh'),
('Bo Bit Tet', 150000, 'Mon chinh'),
('My Y Sot Kem', 120000, 'Mon chinh'),
('Banh Flan', 25000, 'Trang mieng'),
('Che Hat Sen', 30000, 'Trang mieng'),
('Canh Cua Ca Phao', 40000, 'Mon phu');

insert into orders (order_id, customer_id, dish_id, table_number, order_date, quantity) values
(1, 1, 10, '2024-03-01 12:00:00', 2),
(2, 2, 5, '2024-03-01 12:15:00', 1),
(3, 3, 2, '2024-03-01 12:30:00', 3),
(4, 4, 8, '2024-03-02 18:00:00', 2),
(5, 5, 4, '2024-03-02 18:30:00', 1),
(6, 6, 1, '2024-03-02 19:00:00', 2),
(7, 7, 3, '2024-03-03 12:00:00', 1),
(8, 8, 6, '2024-03-03 13:00:00', 5),
(9, 9, 7, '2024-03-04 19:30:00', 2),
(10, 10, 9, '2023-12-20 20:00:00', 1);

-- PHẦN 2: THAO TÁC DỮ LIỆU (DML) - (15 điểm)
-- Câu 3: Cập nhật dữ liệu (10 điểm)
update dishes
set dish_name = 'Bo Bit Tet'
where price = '180000';

update orders
set order_id = 1
where table_number = 12;

-- Câu 4: Cập nhật dữ liệu (5 điểm)


-- PHẦN 3: TRUY VẤN DỮ LIỆU
-- Câu 5: Truy vấn cơ bản (20 điểm)
select dish_id from dishes
where category = 'Mon chinh';
select customer_id from customers
where loyalty_level = 'Gold';
select dish_id from dishes
where price > 100000;

-- Câu 6: Truy vấn nhiều bảng (20 điểm)
-- Lấy ra danh sách gồm: Tên khách hàng (customer_name), Tên món ăn (dish_name), Số lượng (quantity) và Ngày gọi (order_date)



-- Câu 7: Truy vấn gom nhóm (15 điểm)




-- Câu 8: Truy vấn lồng (10 điểm)