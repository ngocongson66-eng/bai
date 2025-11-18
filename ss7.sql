create database ss7;
use ss7;
create table categories(
catalog_name varchar(150) not null unique,
catalog_descriptions text,
catalog_status bit default(1)
);
create table product(
product_id char(5) primary key,
product_name varchar(200) not null unique,
product_price float not null check(product_price>0),
product_title text,
catalog_id int,
catalog_status bit default(1)
);
insert into categories(catalog_name, catalog_descriptions, catalog_status)
value
('Điện thoại', 'Các loại điện thoại thông minh',1),
('Laptop', 'Máy tính bàn',1),
('Phụ kiện', 'Phụ kiện công nghệ',1),
('Gia dụng', 'Đồ dùng',1),
('Thời trang', 'Sản phẩm quần áo mùa đông',0),
('Sách', 'Các loại sách',1),
('Đồ chơi', 'gundam',1);
INSERT INTO product (product_id, product_name, product_price, product_title, catalog_id)
VALUES
('p0001', 'sản phẩm A', 15000, 'Mô tả sản phẩm A', 1),
('p0002', 'sản phảm B', 75000, 'Mô tả sản phẩm B', 3),
('p0003', 'Điện thoại iphone', 120000, 'Điện thoại mới', 1),
('p0004', 'latop lenovo', 220000, 'latop hiệu năng cao', 2),
('P0005', 'Sản phẩm C', 50000, 'Mô tả sản phẩm C', 5),
('P0006', 'Sản phẩm D', 30000, 'Mô tả sản phẩm D', 3),
('P0007', 'Tai nghe airpot', 90000, 'Tai nghe chất lượng', 3),
('P0008', 'Nồi cơm', 85000, 'Đồ gia dụng cần thiết', 4),
('P0009', 'Sản phẩm E', 100000, 'Mô tả sản phẩm E', 1);	
SELECT * 
FROM product
WHERE product_price BETWEEN 10000 AND 100000;
SELECT *
FROM product
WHERE catalog_id IN (1, 3, 5);
select *
from product
where product_name like 'sản%';
select 
   max(product_price) as gia_max,
   min(product_price) as gia_min,
   avg(product_price) as gia_trung_binh
FROM product;
SELECT COUNT(*) AS So_Luong_San_Pham
FROM product;
SELECT *
FROM product
ORDER BY product_price DESC
LIMIT 3;

   