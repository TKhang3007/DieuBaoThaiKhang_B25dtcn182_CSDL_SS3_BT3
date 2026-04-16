create database baitapss3_bt3;
use baitapss3_bt3;

-- 1. Tạo bảng khách hàng với hằng chục cột (mô phỏng bảng lớn)
CREATE TABLE CUSTOMERS (
	CustomerID INT auto_increment PRIMARY KEY , -- Code cu cua bang: CustomerID int primary key IDENTITY(1,1), thay IDENTITY(1,1) bang auto_increment 
	-- (ca hai deu la tu dong tang id, nhung IDENTITY(1,1) la cua SQL Server, con auto_increment la cua MySQl)
	FullName VARCHAR( 100),
	Email VARCHAR(100),
	City VARCHAR(50),
	LastPurchaseDate DATE, -- Ngày mua hàng cuối cùng
	-- Trạng thái tài khoản (Active, Locked. .. )

	Status VARCHAR(20),
	Gender VARCHAR(10),
	DateOfBirth DATE,
	Points INT,
	Address VARCHAR(255)
);

-- phan tich bai toan:
-- Input
-- Bang: CUSTOMERS
-- Cac cot can dung de loc: City, LastPurchaseDate, Status, Email
-- Output
-- Chi can: FullName, Email
-- Tai vi bang co hang chuc cot + hang trieu dong, neu dung SELECT * trong truong hop nay thi no se lay toan bo du lieu -> ton RAM, cham query, nghen he thong

-- 2. Dữ liệu mau với cac "Bay dữ liệu"
INSERT INTO CUSTOMERS (FullName, Email, City, LastPurchaseDate, Status)
VALUES
	(N'Nguyen Văn A', 'anv@gmail.com', N'Hà Nội', '2025-05-20', 'Active' ),
	-- Khách tiềm năng (hơn 6 thang)
	(N'Trần Thị B', 'btt@gmail.com', N'Hà Nội', '2026-02-10', 'Active' ),
	-- Mới mua (loại )
	(N'Le Van C', NULL, N'Ha Noi', '2025-01-15', 'Active' ),
	-- Loi: Không co Email
	(N'Phạm Minh D', 'dpm@gmail.com', N'Ha Noi', '2024-12-01', 'Locked' ),
	-- Lôi: Tài khoản bị khóa
	(N'Hoang An E', 'eha@gmail.com', N'TP HCM', '2025-03-01', 'Active' );
	-- Lôi: Sai thành phố

-- Thiet ke giai phap
-- Yeu cau cua sep + bay du lieu:
-- Dieu kien chinh: City = 'Hà Nội', LastPurchaseDate < '2025-10-01'
-- Loai bo loi: Email IS NOT NULL -> tranh crash he thong mail, Status = 'Active' -> loai tai khoan bi khoa
-- Viet lenh SELECT:
select FullName, Email
from CUSTOMERS
where City = 'Hà Nội'
  and LastPurchaseDate < '2025-10-01'
  and Email is not null
  and Status = 'Active';