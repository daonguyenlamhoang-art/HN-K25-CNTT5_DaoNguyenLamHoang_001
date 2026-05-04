create database Khaosat;
use Khaosat;

-- PHẦN 1: Tạo CSDL và các bảng
create table Books(
book_id VARCHAR(5) primary key not null,
title VARCHAR(150) not null unique,
author VARCHAR(100) not null,
category VARCHAR(50) not null,
price DECIMAL(10,2) not null,
status VARCHAR(20) not null
);

create table Members(
member_id VARCHAR(5) primary key not null,
full_name VARCHAR(100) not null,
email VARCHAR(100) not null unique, 
phone VARCHAR(15) not null,
membership_type VARCHAR(50) not null
);

create table Loans(
loan_id INT primary key not null auto_increment,
book_id varchar(5) not null,
member_id VARCHAR(5) not null,
loan_date DATE not null,
return_date DATE,
foreign key (book_id) references Books(book_id),
foreign key (member_id) references Members(member_id)
);

create table Fines (
fine_id INT primary key not null auto_increment,
loan_id INT not null,
fine_amount DECIMAL(10,2) not null ,
fine_reason VARCHAR(255) not null,
foreign key (loan_id) references Loans(loan_id)
);

-- Thêm ràng buộc cho cột price
alter table Books
modify price DECIMAL(10,2) not null check(price > 0);

-- Thiết lập giá trị mặc định cho cột status
alter table Books
alter column status set default 'Available';

-- Thêm cột published_year (INT) vào bảng Books
alter table Books
add published_year INT;

-- Phần 2: chèn
-- Books
insert into Books(book_id,title,author,category,price,status,published_year)
values 
	('B01', 'Đất rừng phương Nam', 'Đoàn Giỏi', 'Tiểu thuyết', 120000.00, 'Available', 2020),
    ('B02', 'Lập trình Python', 'Nguyễn Anh', 'Công nghệ', 250000.00, 'Borrowed', 2022),
	('B03', 'Kỹ thuật lập trình C', 'Lê Nam', 'Công nghệ', 180000.00, 'Available', 2021),
	('B04', 'Số đỏ', 'Vũ Trọng Phụng', 'Tiểu thuyết', 85000.00, 'Borrowed', 2019),
	('B05', 'Tư duy logic', 'Phạm Minh', 'Kỹ năng', 150000.00, 'Available', 2023);
    
-- Members
insert into Members( member_id,full_name,email,phone,membership_type)
values
	('M01', 'Trần Văn An', 'an.tv@gmail.com', '0912345678', 'Student'),
	('M02', 'Nguyễn Thị Bình', 'binh.nt@gmail.com', '0987654321', 'Teacher'),
	('M03', 'Nguyễn Minh Hiếu', 'hieu.nm@gmail.com', '0911223344', 'Student'),
	('M04', 'Phạm Bảo Ngọc', 'ngoc.pb@gmail.com', '0922334455', 'Guest'),
	('M05', 'Lê Hồng Anh', 'anh.lh@gmail.com', '0933445566', 'Student');
    
-- Loans
insert into Loans (loan_id,book_id,member_id,loan_date,return_date)
values
	(1, 'B02', 'M01', '2025-11-10', '2025-11-20'),
	(2, 'B04', 'M03', '2025-11-12', NULL),
	(3, 'B01', 'M02', '2025-11-15', '2025-11-25'),
	(4, 'B02', 'M05', '2025-12-01', NULL),
	(5, 'B03', 'M01', '2025-12-05', '2025-12-15'),
	(6, 'B05', 'M03', '2025-12-10', NULL);

-- Fines
insert into Fines (fine_id,loan_id,fine_amount,fine_reason)
values
	(1, 1, 15000.00, 'Quá hạn 5 ngày'),
	(2, 3, 5000.00, 'Làm rách trang sách'),
	(3, 5, 20000.00, 'Quá hạn 7 ngày');

-- Cập nhật membership_type
update Members
set membership_type = 'Teacher'
where member_id = 'M01';

-- Tăng giá sách (price) thêm 5%
update Books
set price = price * 1.05
where category = 'Công nghệ';

-- Xóa các khoản phạt (Fines)
delete from Fines
where fine_amount < 10.000;

-- Cập nhật status của tất cả các cuốn sách
update Books
set status = 'lost'
where published_year < 2020;

-- Cập nhật return_date thành ngày hiện tại
update Loans
set return_date = current_date()
where member_id = 'M01' and return_date is null;

-- Liệt kê tất cả sách có giá từ 100,000 đến 500,000
select * from Books
where price >= 100000 and price <= 500000;

-- Lấy thông tin full_name, email của độc giả có họ 'Nguyễn'.
select full_name, email 
from Members 
where full_name LIKE 'Nguyễn%';

-- Hiển thị danh sách sách gồm title, author, sắp xếp theo price giảm dần.
select title, author
from Books
order by price DESC;

-- Lấy ra 3 cuốn sách mới nhất (dựa trên published_year).
select * from Books
order by published_year DESC
limit 3;

-- Hiển thị thông tin mượn sách (Loans) diễn ra trong tháng 11/2025.
select *
from Loans
where loan_date between '2025-11-01' and '2025-11-30';

-- Hiển thị danh sách các cuốn sách có tên (title) bắt đầu bằng chữ 'L' hoặc kết thúc bằng chữ 'n' 
select * from Books
where title LIKE 'L%' and title LIKE '%n';

-- Lấy thông tin các đơn mượn sách có ngày mượn (loan_date) nằm trong khoảng từ '2025-11-01' đến '2025-12-15' .
select * from Loans
where loan_date between '2025-11-01' and '2025-12-15';

-- Hiển thị danh sách độc giả gồm member_id, full_name, phone và sắp xếp theo tên độc giả (full_name) theo bảng chữ cái (A-Z) 
select member_id, full_name, phone
from Members
order by full_name ASC;


















