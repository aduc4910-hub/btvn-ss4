CREATE DATABASE CompanyDB;

-- 2. Sử dụng cơ sở dữ liệu vừa tạo
USE CompanyDB;

-- 3. Tạo bảng Nhân viên
CREATE TABLE NhanVien (
    EmployeeID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50),
    Ho VARCHAR(50)
    );
    ALTER TABLE NhanVien
ADD COLUMN HireDate DATE;

-- 3. Thêm cột Luong (lương nhân viên)
ALTER TABLE NhanVien
ADD COLUMN Luong INT;
INSERT INTO NhanVien (FirstName, Ho, HireDate, Luong)
VALUES
('Minh', 'Nguyen', '2024-03-01', 15000000),
('Lan', 'Tran', '2023-12-15', 18000000),
('Khoa', 'Le', '2025-01-20', 20000000),
('Duc', 'Cao', '2023-02-25', 5000);
UPDATE  NhanVien
SET LUONG = 4800
WHERE employeeId = 2;
UPDATE  NhanVien
SET Hiredate = '2021-08-01'
WHERE firstname = 'Lan';
UPDATE NhanVien
SET HireDate = '2021-08-01'
WHERE EmployeeID = 2;
UPDATE NhanVien
SET HireDate = '2025-01-20'
WHERE EmployeeID = 3;
SET SQL_SAFE_UPDATES = 0;

-- 2. Thực hiện cập nhật
UPDATE NhanVien
SET HireDate = '2021-08-01'
WHERE FirstName = 'David';

-- 3. (Tùy chọn) Bật lại chế độ Safe Update sau khi xong
SET SQL_SAFE_UPDATES = 1;
DELETE FROM NhanVien
WHERE EmployeeID = 1;

-- 3. Xóa tất cả nhân viên có lương nhỏ hơn 5000
DELETE FROM NhanVien
WHERE Luong < 5000;
SELECT * 
FROM NhanVien;
SELECT *
FROM NhanVien
WHERE LUONG > 5000;
SELECT *
FROM NhanVien
ORDER BY Hiredate DESC;
DELETE FROM NhanVien
WHERE EmployeeID = 2;
ALTER TABLE NhanVien
ADD COLUMN BoPhan VARCHAR(50);
UPDATE NhanVien
SET BoPhan = 'Kinh Doanh' WHERE EmployeeID = 9;
UPDATE NhanVien
SET BoPhan = 'Ke Toan' WHERE EmployeeID = 10;
UPDATE NhanVien
SET BoPhan = 'Nhan Su' WHERE EmployeeID = 11;
UPDATE NhanVien
SET BoPhan = 'Kinh Doanh' WHERE EmployeeID = 12;
SELECT BoPhan, COUNT(*) AS SoLuongNhanVien, AVG(Luong) AS LuongTrungBinh
FROM NhanVien
GROUP BY BoPhan
HAVING AVG(Luong) > 5000;

