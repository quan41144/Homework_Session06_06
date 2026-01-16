-- Create database Homework_session06_06
create database Homework_session06_06;
-- Create table Orders
create table orders(
	id serial primary key,
	customer_id int,
	order_date date,
	total_amount numeric(10,2)
);
Dưới đây là câu lệnh để tạo bảng orders và thêm 10 dòng dữ liệu.

Mình đã chọn customer_id tương ứng với danh sách khách hàng (ID từ 1 đến 7) mà bạn đã tạo trước đó, trong đó có một số khách hàng mua nhiều lần (ví dụ: ID 1 và 2) để dữ liệu phong phú hơn.

SQL
-- 1. Tạo bảng orders
CREATE TABLE orders(
    id SERIAL PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount NUMERIC(10,2)
);

-- 2. Thêm 10 đơn hàng mẫu
insert into orders (customer_id, order_date, total_amount) values
(1, '2025-10-01', 500000.00),
(2, '2025-10-03', 1200000.00),
(1, '2025-10-05', 300000.00),
(3, '2025-10-10', 2500000.00),
(4, '2025-10-12', 5000000.00),
(5, '2025-10-15', 150000.00),
(2, '2025-10-20', 900000.00),
(6, '2025-10-25', 1800000.00),
(7, '2025-10-28', 450000.00),
(4, '2025-11-01', 3200000.00);
select * from orders;
-- Hiển thị tổng doanh thu, số đơn hàng, giá trị trung bình mỗi đơn (dùng SUM, COUNT, AVG) - Đặt bí danh cột lần lượt là total_revenue, total_orders, average_order_value
select sum(total_amount) as total_revenue, count(id) as total_orders, avg(total_amount) "average_order_value"
from orders;

-- Nhóm dữ liệu theo năm đặt hàng, hiển thị doanh thu từng năm (GROUP BY EXTRACT(YEAR FROM order_date))
select extract(year from order_date) as "Năm", sum(total_amount) as "Tổng doanh thu"
from orders
group by extract(year from order_date)
order by "Năm";

-- Chỉ hiển thị các năm có doanh thu trên 50 triệu (HAVING)
select extract(year from order_date) as "Year", sum(total_amount) as total_revenus
from orders
group by extract(year from order_date)
having sum(total_amount) > 50000000;

-- Hiển thị 5 đơn hàng có giá trị cao nhất (dùng ORDER BY + LIMIT)
select * from orders
order by total_amount desc limit 5 offset 0;